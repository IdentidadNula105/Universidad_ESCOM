const form = document.getElementById("formchido");

function CalcularRaices(a, b, c){
    let m1, m2, det, tps;
    det = b**2 - 4*a*c;
    if(det<0){
        m1 = -b/2*a;
        m2 = Math.sqrt((-1)*det)/(2*a);
        tps = 1;
    } else {
        m1 = (-b + Math.sqrt(det))/(2*a);
        m2 = (-b - Math.sqrt(det))/(2*a);
        tps = 2;
    }

    return {m1: m1, m2: m2, tps: tps};
}

function ConjuntoSol(Raices){
    let y1, y2;
    if(Raices.tps==1){
        y1 = `e^(${Raices.m1.toFixed(2)}x)cos(${Raices.m2.toFixed(2)}x)`;
        y2 = `e^(${Raices.m1.toFixed(2)}x)sen(${Raices.m2.toFixed(2)}x)`
    } else if(Raices.tps==2){
        y1 = `e^(${Raices.m1.toFixed(2)}x)`;
        if(Raices.m1==Raices.m2)
            y2 = `xe^(${Raices.m2.toFixed(2)}x)`;
        else 
            y2 = `e^(${Raices.m2.toFixed(2)}x)`;
        
    }
    return {y1: y1, y2: y2};
}

form.addEventListener("submit", (event) => {
    event.preventDefault();
    
    let Sol, Raices;
    let a = document.getElementById("a").value;
    let b = document.getElementById("b").value;
    let c = document.getElementById("c").value;

    if(a == 0){
    Swal.fire({
        title: "A no puede ser cero",
        icon: "error",
        confirmButtonColor: '#e41b1bff',
        confirmButtonText: "Ok"
    });
    } else{
        Raices = CalcularRaices(a, b, c);
        ConjSol = ConjuntoSol(Raices);
        document.getElementById("resultado").classList.remove("oculto");
        document.getElementById("resultado").classList.add("card2");

        document.getElementById("resultado").innerText = 
        `Solucion:

        1. (${a})m^2 + (${b})m + (${c}) = 0
        2. m1 = ${Raices.m1.toFixed(2)}, m2 = ${Raices.m2.toFixed(2)}
        3. y1 = ${ConjSol.y1}, y2 = ${ConjSol.y2}
        4. yc = C1${ConjSol.y1} + C2${ConjSol.y2}
        `;
    }
});