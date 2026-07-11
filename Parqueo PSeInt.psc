Algoritmo Parqueo
	Definir vehiculos Como Caracter
	Definir opc Como Entero
	Dimension vehiculos[10,3]
	Repetir
		Limpiar Pantalla
		Escribir "=====MENU PRINCIPAL====="
		Escribir "1- Registrar vehículos"
		Escribir "2- Mostrar vehículos"
		Escribir "3- Actualizar vehículos"
		Escribir "4- Eliminar vehículos"
		Escribir "5- Salir"
		Escribir "Digite una Opción []"
		Leer opc
		Segun opc Hacer
			1:
				Limpiar Pantalla
				Escribir "REGISTRAR VEHÍCULOS"
				RegistrarVehículos(vehiculos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
			2:
				Limpiar Pantalla
				Escribir "MOSTRAR VEHÍCULOS"
				MostrarVehículos(vehiculos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
			3:
				Limpiar Pantalla
				Escribir "ACTUALIZAR VEHÍCULOS"
				ActualizarVehículos(vehiculos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
			4:
				Limpiar Pantalla
				Escribir "ELIMINAR VEHÍCULOS"
				EliminarRegistros(vehiculos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
		Fin Segun
	Hasta Que opc=5
FinAlgoritmo
SubProceso RegistrarVehículos(vehiculos)
	Definir i Como Entero
	Para i=1 Hasta 10 Hacer
		Si vehiculos[i,1]=="" Entonces
			Escribir Sin Saltar "Número de placa: "
			Leer vehiculos[i,1]
			Escribir Sin Saltar "Propietario: "
			Leer vehiculos[i,2]
			Escribir Sin Saltar "Marca: "
			Leer vehiculos[i,3]
			Escribir "Vehículo registrado con éxito"
		Fin Si
	Fin Para 
	Escribir "No hay más espacio para almacenar registros"
FinSubProceso	
SubProceso MostrarVehículos(vehiculos)
	Definir i Como Entero
	Escribir "PLACA     PROPIETARIO     MARCA"
	Para i=1 Hasta 10 Hacer
		Si vehiculos[i,1]<>"" Entonces
			Escribir vehiculos[i,1], "                ", vehiculos[i,2], "              ", vehiculos[i,3]
		Fin Si
	Fin Para
FinSubProceso
SubProceso EliminarRegistros(vehiculos)
	Definir i Como Entero
	Definir placa Como Caracter
	Escribir Sin Saltar"Escribir placa del vehículo: "
	Leer placa
	Para i=1 Hasta 10 Hacer
		Si vehiculos[i,1]==placa Entonces
			vehiculos[i,1]=""
			vehiculos[i,2]=""
			vehiculos[i,3]=""
			Escribir "Registro eliminado correctamente !!!"
		Fin Si
	Fin Para
FinSubProceso
SubProceso ActualizarVehículos(vehiculos)
	Definir i Como Entero
	Definir placa Como Caracter
	Escribir "Digite la placa del vehículo: "
	Leer placa
	Para i=1 Hasta 10 Hacer
		Si vehiculos[i,1] = placa Entonces
			
            Escribir "Número de placa:"
            Leer vehiculos[i,1]
			
            Escribir "Propietario:"
            Leer vehiculos[i,2]
			
            Escribir "Marca:"
            Leer vehiculos[i,3]
		Fin Si
	Fin Para
FinSubProceso