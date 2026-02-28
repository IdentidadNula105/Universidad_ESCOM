const inputFecha = document.getElementById("fecha");
const hoy = new Date();

// Mínimo: 48 horas después
const minDate = new Date(hoy.getTime() + 48 * 60 * 60 * 1000);
// Máximo: 3 meses después
const maxDate = new Date();
maxDate.setMonth(maxDate.getMonth() + 3);

// Convertir a formato YYYY-MM-DD
const formato = (fecha) => fecha.toISOString().split("T")[0];

inputFecha.min = formato(minDate);
inputFecha.max = formato(maxDate);
