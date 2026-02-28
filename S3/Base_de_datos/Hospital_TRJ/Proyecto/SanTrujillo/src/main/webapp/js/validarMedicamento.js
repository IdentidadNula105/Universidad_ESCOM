function validar() {
    var lote = document.getElementById("lote").value;
    var costo = document.getElementById("costo").value;
    var stock = document.getElementById("stock").value;
    var contenido = document.getElementById("contenido").value;

    // Validar que el lote no esté vacío
    if (lote.trim().length < 1) {
        alert("⚠️ El campo Lote es obligatorio.");
        return false;
    }

    // Validar costo positivo
    if (costo <= 0 || costo === "") {
        alert("⚠️ El costo debe ser mayor a 0.");
        return false;
    }

    // Validar stock no negativo
    if (stock < 0 || stock === "") {
        alert("⚠️ El stock no puede ser negativo.");
        return false;
    }
    
    // Validar contenido positivo
    if (contenido <= 0 || contenido === "") {
        alert("⚠️ El contenido total debe ser mayor a 0.");
        return false;
    }

    // Si todo está bien
    return true;
}

