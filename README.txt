NBA APP - PROYECTO CORREGIDO
============================

REQUISITOS
- Xcode para macOS.
- Abrir el archivo: NBA App.xcodeproj

CREDENCIALES DE PRUEBA
- Correo: usuario@gmail.com
- Contraseña: 123456

FLUJO DE LA APLICACION
1. Al iniciar aparece el LaunchScreen con el logo NBA y el texto de Cibertec.
2. La pantalla Login solicita correo y contraseña.
3. Se validan campos vacios, formato del correo, longitud minima de la contraseña y credenciales.
4. Solo con las credenciales de prueba se navega al listado.
5. El listado muestra tres partidos en un UITableView con logos, nombres de equipos y puntajes.

ARCHIVOS PRINCIPALES
- LoginViewController.swift: pantalla y validaciones del Login.
- ListadoViewController.swift: datos y UITableView de partidos.
- PartidoTableViewCell.swift: conexiones @IBOutlet de cada celda.
- Base.lproj/Main.storyboard: interfaces, conexiones y navegacion.
- Base.lproj/LaunchScreen.storyboard: pantalla inicial.
- Assets.xcassets: logo NBA e imagenes de los equipos.

NOTAS
- Los resultados (150-123) son datos de muestra para reproducir el prototipo del Word;
  no representan resultados en vivo ni se consultan desde una API.
- El registro y la recuperacion por correo muestran mensajes informativos, porque esas
  funcionalidades no estan definidas en la evaluacion T02.
- El proyecto conserva UIKit, Storyboard, @IBOutlet, @IBAction, UITableView,
  UITableViewDataSource y UITableViewDelegate, siguiendo el material de clase compartido.
