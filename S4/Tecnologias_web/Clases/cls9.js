for(cuenta=1; cuenta<4; cuenta++){
    console.log("Ventana de prueba \n Me veo:" + cuenta);
}
/*
Diferencia de:
let: solo se puede utilizar en el ámbito en el que es declarado (variable local)
var: se puede usar fuera del ambito (variable global)
*/ 
function fechaHoy(){
    var fecha = new Date();
    var meses = ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"]

    
    var dia = fecha.getDate();
    var mes = meses[fecha.getMonth() + 1];
    var year = fecha.getFullYear();

    alert("Hoy es "+dia+" de "+mes+" de "+year)
}

function Saludar(nombre){
    console.log("Hola, tu nombre es: "+nombre+" ...")
}

const usuario = {nombre: "Juan", edad: 23}

console.log()

