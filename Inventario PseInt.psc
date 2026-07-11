Algoritmo Inventario
	Definir productos Como Caracter
	Definir opc Como Entero
	Dimension productos[10,3]
	Repetir
		Limpiar Pantalla
		Escribir "=====MENU PRINCIPAL====="
		Escribir "1- Registrar productos"
		Escribir "2- Mostrar productos"
		Escribir "3- Actualizar productos"
		Escribir "4- Eliminar productos"
		Escribir "5- Salir"
		Escribir "Digite una Opción []"
		Leer opc
		Segun opc Hacer
			1:
				Limpiar Pantalla
				Escribir "REGISTRAR PRODUCTOS"
				RegistrarProductos(productos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
			2:
				Limpiar Pantalla
				Escribir "MOSTRAR PRODUCTOS"
				MostrarProductos(productos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
			3:
				Limpiar Pantalla
				Escribir "ACTUALIZAR PRODUCTOS"
				ActualizarProductos(productos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
			4:
				Limpiar Pantalla
				Escribir "ELIMINAR PRODUCTOS"
				EliminarRegistros(productos)
				Escribir "Presione una tecla para regresar al menú"
				Esperar Tecla
		Fin Segun
	Hasta Que opc=5
FinAlgoritmo
SubProceso RegistrarProductos(productos)
	Definir i Como Entero
	Para i=1 Hasta 10 Hacer
		Si productos[i,1]=="" Entonces
			Escribir Sin Saltar "Código: "
			Leer productos[i,1]
			Escribir Sin Saltar "Nombre: "
			Leer productos[i,2]
			Escribir Sin Saltar "Cantidad: "
			Leer productos[i,3]
			Escribir "Productos registrados con éxito"
		Fin Si
	Fin Para 
	Escribir "No hay más espacio para almacenar registros"
FinSubProceso	
SubProceso MostrarProductos(productos)
	Definir i Como Entero
	Escribir "CODIGO     NOMBRE     Cantidad"
	Para i=1 Hasta 10 Hacer
		Si productos[i,1]<>"" Entonces
			Escribir productos[i,1], "                  ", productos[i,2], "              ", productos[i,3]
		Fin Si
	Fin Para
FinSubProceso
SubProceso EliminarRegistros(productos)
	Definir i Como Entero
	Definir codigo Como Caracter
	Escribir Sin Saltar"Escribir código del producto: "
	Leer codigo
	Para i=1 Hasta 10 Hacer
		Si productos[i,1]==codigo Entonces
			productos[i,1]=""
			productos[i,2]=""
			productos[i,3]=""
			Escribir "Registro eliminado correctamente !!!"
		Fin Si
	Fin Para
FinSubProceso
SubProceso ActualizarProductos(productos)
	Definir i Como Entero
	Definir codigo Como Caracter
	Escribir "Digite el código del producto: "
	Leer codigo
	Para i=1 Hasta 10 Hacer
		Si productos[i,1] = codigo Entonces
			
            Escribir "Código:"
            Leer productos[i,1]
			
            Escribir "Nombre:"
            Leer productos[i,2]
			
            Escribir "Cantidad:"
            Leer productos[i,3]
		Fin Si
	Fin Para
FinSubProceso