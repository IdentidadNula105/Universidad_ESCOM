#DAJR Y MPN 14/04/2026
#Encontrar todos los correos, links y fechas de una página web, dada su URL y guardar los resultados en un archivo respectivo
import requests
import re
import urllib

def foundEmail(html):
    AlfMMG = r'[\w+\-]' 
    Alf = r'\w'

    USUARIO = rf"{AlfMMG}+(?:\.{AlfMMG}+)*"
    DOMINIO = rf"{Alf}+(?:\.{Alf}+)*\.[a-zA-Z]{{2,}}"

    expR = rf"{USUARIO}@{DOMINIO}"

    p = re.compile(expR)
    m = set(p.findall(str(html)))
    
    return m

def foundLink(html):
    A_RES = r'[\w\-\.~?:#=&!\[\];*\'()$]'
    C_DOM = r'\w+(?:-\w+)*'

    PROT = r'[a-zA-Z]+'
    DOM = rf'{C_DOM}(?:\.{C_DOM})*\.[a-zA-Z]+(?::\d{{1,4}})?'
    PATH_RES = rf'/(?:{A_RES})+(?:/(?:{A_RES})+)*/?'

    #expR = rf'(?:{PROT}://)?{DOM}(?:{PATH_RES})?'
    expR1 = rf'<a href="(?:{PROT}://){DOM}(?:{PATH_RES})?"'
    expR2 = rf'(?:{PROT}://){DOM}(?:{PATH_RES})?'

    #Filtrado
    p1, p2= re.compile(expR1), re.compile(expR2)
    m = p2.findall(" ".join(set(p1.findall(str(html)))))
    
    return m

def foundDate(html):
    #Primer formato.
    FCH_D = r'(?:0?[1-9]|[12]\d|3[01])'

    FCH_M = r'(?:0?[1-9]|1[012])'

    FCH_A = r'(?:\d{4})'

    SEP = r'[-./\\]'

    # Segundo formato.
    M = r'(?:[Ee]nero|[Ff]ebrero|[Mm]arzo|[Aa]bril|[Mm]ayo|[Jj]unio|[Jj]ulio|[Aa]gosto|[Ss]eptiembre|[Oo]ctubre|[Nn]oviembre|[Dd]iciembre)'

    # Tercer formato.
    M_ABREV = r'(?:JAN|FEB|MAR|APR|MAY|JUN|JUL|AUG|SEP|OCT|NOV|DEC|ENE|FEB|MAR|ABR|MAY|JUN|JUL|AGO|SET|OCT|NOV|DIC)'

    # Formato numérico: DD/MM/AAAA o AAAA/MM/DD
    f_num = rf'(?:{FCH_D}{SEP}{FCH_M}{SEP}{FCH_A}|{FCH_A}{SEP}{FCH_M}{SEP}{FCH_D})'

    # Formato de texto: DD de Mes de AAAA
    f_txt = rf'(?:{FCH_D}\s+de\s+{M}\s+(?:de|del)\s+{FCH_A})'

    # Formato de abreviado: MMM DD, AAAA
    f_abv = rf'(?:{M_ABREV}\s+{FCH_D},?\s+{FCH_A})'

    expR = rf'(?:{f_num}|{f_txt}|{f_abv})'

    p = re.compile(expR, re.IGNORECASE)
    m = set(p.findall(str(html)))
    
    return m

def writeFile(l_Email, l_Link, l_Date, fEmailname, fLinkname, fDatename, modApert):
    with open(str(fEmailname)+'.txt', modApert, encoding="UTF-8") as f:
        if len(l_Email):
            for x in l_Email:
                f.write(x+'\n')
        else:
            print("No se encontraron correos.")

    with open(str(fLinkname)+'.txt', modApert, encoding="UTF-8") as g:        
        if len(l_Link):
            for x in l_Link:
                g.write(x+'\n')
        else:
            print("No se encontraron link's.")
    
    with open(str(fDatename)+'.txt', modApert, encoding="UTF-8") as h:    
        if len(l_Date):
            for x in l_Date:
                h.write(x+'\n')
        else:
            print("No se encontraron fechas.")

def saveHtml(html, filename):
    with open(filename+'.txt', 'w', encoding="UTF-8") as f:
        f.write(html)

def validarURL(url):
    """
    try:
        r = requests.head(url, timeout=5) # El método HEAD es más rápido para validar
        return r.status_code < 400
    except:
        return False
    """
    req = urllib.request.Request(url)

    try: 
        urllib.request.urlopen(req)
    except urllib.error.URLError as e:
        print(e.reason)
        return 0
    return 1

def extractURL(filename):
    URL = []
    with open(filename+'.txt', 'r', encoding="UTF-8") as f:
        for i in f:
            URL.append(i.replace("\n", ""))
    return URL

def extractEmail(filename):
    Email = []
    try:
        with open(filename+'.txt', 'r', encoding="UTF-8") as f:
            for i in f:
                Email.append(i.replace("\n", ""))
    except FileNotFoundError:
        pass
    
    return set(Email)

def extractLink(filename):
    Link = []
    try:
        with open(filename+'.txt', 'r', encoding="UTF-8") as f:
            for i in f:
                Link.append(i.replace("\n", ""))
    except FileNotFoundError:
        pass
    
    return set(Link)

def extractDate(filename):
    Date = []
    try:
        with open(filename+'.txt', 'r', encoding="UTF-8") as f:
            for i in f:
                Date.append(i.replace("\n", ""))
    except FileNotFoundError:
        pass
    
    return set(Date)

def extractHtml(url):
    with requests.get(url) as response:
        html = response.text
    return html

def main():
    dir = []
    html = []
    conf = 11
    band = True
    
    Email = extractEmail('Correos')
    Link = extractLink('Links')
    Date = extractDate('Fechas')
    
    while conf != 1 and conf != 0:
        conf = int(input("Desea extraer del archivo URL? 1/0: "))
        print(conf)
    
    if conf == 0:
        dir.append(input("Primera dirección URL: "))

        dir.append(input("Segunda dirección URL: "))

        dir.append(input("Tercera dirección URL: "))
    else: 
        dir = extractURL("URL")
        
    #Se omite la parte de validar los links, ya que requiere un poco mas que un simple True...
    """
    for i in dir:
        band = band and validarURL(i)
    """
    
    if band:
        print("Link's ingresados:")
        print(*dir, sep='\n')
        
        i = 0
        for x in dir:
            html.append(extractHtml(x))
            saveHtml(html[i], rf'html{i+1}')
            i = i + 1
        
        for y in range(len(dir)):            
            Email.update(foundEmail(html[y]))
            Link.update(foundLink(html[y]))
            Date.update(foundDate(html[y]))
            
        writeFile(Email, Link, Date, 'Correos', 'Links', 'Fechas', 'w')
        print(f"\na) {len(Email)} correos leidos:")
        print(*Email, sep="\n")
        
        print(f"\nb) {len(Link)} links leidos:")
        print(*Link, sep="\n")
        
        print(f"\nc) {len(Date)} fechas leidas:")
        print(*Date, sep="\n")
        
        print("\nOperación exitosa.")
    else:
        print("Algún link no fue válido o no hay conexión a la red.")

main()