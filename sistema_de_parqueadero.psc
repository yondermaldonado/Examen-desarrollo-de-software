
SubProceso Consultar_disponibilidad(dispo)
	Escribir "quedan ",dispo
FinSubProceso
SubProceso entrada <- Reguistrar_entrada(dispo,s) 
    dispo <- dispo - s
	Si  dispo > en Entonces
		Escribir "si hay espacio"
	SiNo
		Escribir "no hay espacio disponibles"
	Fin Si
FinSubProceso
SubProceso Registrar_salida(dispo,a)
	dispo <- dispo - a
	Si  dispo > en Entonces
		Escribir "adios"
	SiNo
		Escribir "no hay autos"
	Fin Si
FinSubProceso
Algoritmo sistema_de_parqueadero
    dispo <- 20
	definir menu Como Caracter
	Repetir
	Escribir "-------Bienvenido al parqueadero-------"
	Escribir "a. consultar disponivilidad"
	Escribir "b. registrar entrado"
	Escribir "c. Registrar salida"
	Escribir "0. Salida"
	Leer menu
		Segun menu Hacer
			caso"a": 
				Consultar_disponibilidad(dispo)
			caso"b":
				Escribir "dime cuantos entrar"
				Leer s
				abc <- Reguistrar_entrada(dispo,s)
				dispo <- dispo - s
				Escribir ""
			caso"c":
				Escribir "dime cuantos se van"
				Leer d
				Registrar_salida(dispo,d)
				dispo <- dispo + d
		Fin Segun
	Hasta Que menu = "0"
FinAlgoritmo
