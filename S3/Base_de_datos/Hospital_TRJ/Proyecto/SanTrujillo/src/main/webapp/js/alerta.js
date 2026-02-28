const alerta = () => {
	Swal.fire({
		title: "Cita apartada",
		text: "Recuerda que tienes 8 horas para pagar. Dirígete a Citas Pendientes (botón amarillo)",
		icon: "success",
		confirmButtonText: "Ok"
	}).then((res) => {      // Se que no ocupo res, pero es para saber que devuelve un json
		window.location.href = "indPaciente.jsp";
	});
};

const alertaPagar = () => {
	Swal.fire({
		title: "Cita pagada",
		text: "¡Ten un buen día!",
		icon: "success",
		confirmButtonText: "Ok"
	}).then((res) => {
		// Se que no ocupo res, pero es para saber que devuelve un json
		window.location.href = "indPaciente.jsp";
	});
};

const loginExitoso = () => {
	Swal.fire({
		title: "Sesión iniciada",
		icon: "success",
		confirmButtonText: "Ok"
	});
};

const loginFallido = () => {
	Swal.fire({
		title: "Usuario o contraseña incorrectos",
		icon: "error",
		confirmButtonText: "Ok"
	});
};