function validarBoleta(){
    var p = document.forms.datos.numBol.value;
    var patron = /(|PP|PE)\d{10}$/
    document.forms.datos.resultado.value = patron.test(p);

    if(patron.test(p)==false){
        alert("Boleta incorrecta")
    } else {
        alert("Boleta correcta.")
    }
}