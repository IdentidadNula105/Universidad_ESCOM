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
print(expR)