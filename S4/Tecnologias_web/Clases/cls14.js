const ObjName = {Nombre:"Jorge", Apellido:"Cruz", Edad: "30"}
console.log("Me llamo "+ObjName.Nombre+" "+ObjName.Apellido+"y tengo "+ObjName.Edad)

let primos = [{modelo:"RAZER", Serie:"XD34"}, {modelo:"LOGITECH", Serie:"X-23"}, {modelo:"YANPOL", Serie:"1"}]
console.log(primos[2].modelo)
console.log(primos.length)

let profesor = {
        nombre: "Jorge",
        Apellido: "Cruz",
        academia: "Ciencias Básicas",
        uas: [{nombre: "Matematicas Avanzadas para la Ingenieria"}, {nombre: "Probabilidad y Estadistica"}, {nombre: "Analisis Vectorial"}],
        horario: {turno:"Matutino"}
    }

console.log("Soy el profesor "+profesor.nombre+" "+profesor.Apellido+", estoy en la academia "+profesor.academia+" e imparto "+profesor.uas.length+" materias: "+profesor.uas[0].nombre+", "+profesor.uas[1].nombre+" y "+profesor.uas[2].nombre+", estoy en el turno "+profesor.horario.turno+".");