function formulario(){
    document.getElementById("operacion").addEventListener("click", 
    function(e){
        e.preventDefault();
        let tel = document.getElementById("tel").value;
        let bol = document.getElementById("bol").value;

        
        let suma= parseInt (num1) + parseInt (num2);
        //alert("La suma es: " + suma);
        if (isNaN(suma)){
            suma="No ingresaste números";
            alert("Por favor ingrese números válidos");
            document.getElementById("res").innerHTML=suma;
        }else{
            document.getElementById("res").innerHTML=suma;
        }
    });

    
    }