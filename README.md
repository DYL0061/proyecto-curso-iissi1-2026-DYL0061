# Gestor de Empleados

## Miembros del grupo L4-FJO-9

1. Amireh, Marwan
2. Angulo Pérez, Jaime
3. Medina Domínguez, Juan José
4. Rodríguez Rodríguez, Miguel Ángel

## 1. Introducción al problema

 **Gestor de Empleados**.<br>
 Con este proyecto, buscamos solucionar un problema real. Un encargado de limpieza hospitalaria que necesita una forma cómoda y simple de administrar su personal.<br>
 El producto va dirigido a jefes y responsables que necesiten llevar un control de sus empleados y organizarlos.<br>
 Nuestro cliente es un encargado, que trabaja en el hospital Virgen del Rocío, cubriendo el turno de noche.<br>
 Partimos de una solución pobre y falta de funcionalidad ya implementada. Nuestro objetivo es proporcionar un sistema eficiente, escalable y mantenible en el tiempo, que pueda facilitar el registro de información, y la planificación, tanto a corto, como a largo plazo. 

 [Charla con el cliente](Anexo/Transcripción.md)

## 2. Glosario de términos

| **Término** | **Definición** | **Imagen** |
|:---|:---|:---:|
| **Área** | Zona del hospital en la que existen puestos que han de ser cubiertos, como cocina, maternal, infantil o traumatología. | <img width="120" alt="Área hospitalaria" src="https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=240&h=150&q=80" /> |
| **Ausencia** | Situación en la que un trabajador no acude a trabajar. Puede deberse a permiso, licencia, vacaciones, baja, accidente, etc. | <img width="120" alt="Ausencia laboral" src="https://blog.servitalent.com/hubfs/absentismo%20laboral.jpg" /> |
| **Baja** | Periodo en el que un trabajador se encuentra ausente debido a problemas de salud, principalmente. | <img width="120" alt="Atención sanitaria" src="https://guidedimagerydownloads.com/wp-content/uploads/Dollarphotoclub_73593698.jpg" /> |
| **Cambio de vacaciones** | Solicitud de un trabajador para modificar sus vacaciones. Se realiza por escrito y, si se aprueba, se registra el cambio. | <img width="120" alt="Destino vacacional" src="https://media.istockphoto.com/id/2094317337/photo/man-looking-at-calendar-on-phone-and-laptop-early-in-the-morning-for-planning-the-day-digital.jpg?s=170667a&w=0&k=20&c=oUH7UM9xd5Qxz514nBSmv9XUZbEjLbmItLF_sjLJmx4=" /> |
| **Contrato** | Relación pactada del trabajador con el hospital. La finalización del contrato es uno de los motivos por los que se ausenta un trabajador. | <img width="120" alt="Contrato laboral" src="https://contratos.aecxa.com/wp-content/uploads/2025/08/crear-contratos-online-1-768x768.png" /> |
| **Cuadrante** | Tabla o documento utilizado para organizar y registrar la planificación de trabajadores, permisos, vacaciones, etc. | <img width="120" alt="Cuadrante de planificación" src="https://images.ctfassets.net/p03bi75xct27/1WvJ86F5UWcpMam6iTmcoY/b84cff4a8bb983e0f2262f813a873838/Plantilla_cuadrante_mensual_excel_gratis__1_.png" /> |
| **Día de descanso** | Fecha en la que el trabajador no ejerce porque corresponde a su descanso. En el estadillo aparece mediante D. | <img width="120" alt="Descanso" src="https://www.adeccoinstitute.es/wp-content/uploads/2023/07/Descansos-durante-la-jornada-laboral.jpg" /> |    
| **Día disfrutado** | Fecha en la que finalmente el trabajador disfruta un permiso que previamente había solicitado. | <img width="120" alt="Día disfrutado en calendario" src="https://media.istockphoto.com/id/881217980/photo/networking-at-a-coffee-break.jpg?s=170667a&w=0&k=20&c=Jh1pCVtOGvrF13wefw6GoHM20pTuZsn2ad5x-YIPoSw=" /> |
| **Día festivo** | Fecha que debe tenerse en cuenta para organizar los trabajadores y los permisos.  | <img width="120" alt="Día festivo" src="https://tse4.mm.bing.net/th/id/OIP.OLg80u5J2gPBNQ3qF06nGAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3" /> |
| **Día solicitado** | Fecha en la que el trabajador solicita disfrutar un permiso o descanso. | <img width="120" alt="Solicitud de permiso por ordenador" src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=240&h=150&q=80" /> |
| **Día trabajado** | Fecha en la que el trabajador ejerce su labor. En el estadillo se representa con T. | <img width="120" alt="Profesional trabajando en el hospital" src="https://images.unsplash.com/photo-1521737711867-e3b97375f902?auto=format&fit=crop&w=240&h=150&q=80" /> |
| **Estadillo** | Documento oficial que se envía a la oficina donde se indica la situación de cada trabajador. | <img width="120" alt="Estadillo de trabajadores con registros" src="https://www.slideteam.net/wp/wp-content/uploads/2023/07/Hoja-de-trabajo-del-empleado-con-objetivos-y-cronograma-del-proyecto-7.png" /> |
| **Falta injustificada** | Ausencia del trabajador sin una causa justificada. También se registra si se marcha antes sin motivo justificado. | <img width="120" alt="Puesto de trabajo sin cubrir" src="https://tse4.mm.bing.net/th/id/OIP.SXsFAsMSrKYNYSPVRs52LAAAAA?r=0&rs=1&pid=ImgDetMain&o=7&rm=3" /> |
| **Falta justificada** | Ausencia del trabajador por motivos legítimos. | <img width="120" alt="Justificante médico" src="https://tse3.mm.bing.net/th/id/OIP.ZbcpNnyEVIM-4z4NwmdLpAHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3" /> |
| **Ficha del trabajador** | Información asociada a cada trabajador donde se registran, entre otras cosas, sus permisos durante el año. | <img width="120" alt="Ficha digital del trabajador" src="https://imgv2-2-f.scribdassets.com/img/document/866465542/original/fa743d2303/1?v=1" /> |
| **Fichaje (Pica Digital)** | Registro de la entrada y salida de un trabajador. El sistema registra las horas mediante una tarjeta digital, situada en cada una de las áreas. | <img width="120" alt="Fichaje mediante tarjeta digital" src="https://rfidtag.com/wp-content/uploads/2025/09/1.-What-is-RFID-Worker-Tracking.jpg" /> |
| **Hora de entrada** | Hora a la que el trabajador comienza a trabajar, registrada mediante el sistema de fichaje. | <img width="120" alt="Registro de entrada" src="https://www.shutterstock.com/image-photo/clock-8-oclock-260nw-281328350.jpg" /> |
| **Hora de salida** | Hora a la que el trabajador termina de trabajar un determinado día, registrada mediante el sistema de fichaje. | <img width="120" alt="Reloj que registra la hora de salida" src="https://static3.depositphotos.com/1005855/211/i/950/depositphotos_2116034-stock-photo-three-oclock.jpg" /> |
| **Hora de salida anticipada** | Registro del horario en el que un trabajador termina su jornada antes de lo habitual por algún motivo. | <img width="120" alt="Reloj de pared" src="https://fotografias.antena3.com/clipping/cmsimages01/2021/10/22/05749F08-8F3D-44F6-A485-F81C85947D02/default.jpg?crop=16:9&optimize=low&format=webply" /> |
| **Horas acumuladas** | Total de horas trabajadas por un empleado según sus registros de trabajo o fichaje. | <img width="120" alt="Gráfico de horas acumuladas" src="https://imagenes.eleconomista.com.mx/files/webp_768_768/uploads/2018/06/08/66e4e25326c3a.png" /> |
| **Licencia** | Tipo de ausencia que puede producirse por determinadas circunstancias, como una intervención familiar, una intervención propia o un examen. | <img width="120" alt="Documento de licencia" src="https://www.packagingcorp.com/wp-content/uploads/2023/06/Permiso-de-ausencia-992x661.jpg" /> |
| **Permiso** | Ausencia solicitada por un trabajador. | <img width="120" alt="Solicitud de permiso laboral" src="https://www.bloghispanodenegocios.com/wp-content/uploads/2018/10/Requisitos-para-obtener-permiso-de-trabajo-categoria-c08-640x280.jpg" /> |
| **Refuerzo** | Persona de apoyo que realiza tareas complementarias y puede ocupar un puesto cuando es necesario. | <img width="120" alt="Equipo de profesionales sanitarios" src="https://png.pngtree.com/thumb_back/fh260/background/20230321/pngtree-the-two-male-colleagues-in-the-office-photo-image_1991854.jpg" /> |
| **Situación laboral diaria** | Estado en el que se encuentra un trabajador en un día concreto: trabaja, descanso, permiso, vacaciones, enfermedad, accidente, etc. | <img width="120" alt="Planificación diaria del personal" src="https://img.freepik.com/fotos-premium/trabajador-hospital-haciendo-limpieza-habitacion-ilustracion-generativa-ia_145713-3060.jpg?w=1380" /> |
| **Solicitud** | Petición realizada por el trabajador, por ejemplo para solicitar un día de descanso o un cambio de vacaciones. | <img width="120" alt="Solicitud realizada por ordenador" src="https://s1.abcstatics.com/abc/www/multimedia/sevilla/2023/06/09/ordenador-RHm0lEGWsLuxCkHWxF6yxcM-1200x840@abc.jpeg" /> |
| **Sustituto** | Persona encargada de cubrir una labor mientras el trabajador no puede ejercer por motivo alguno. | <img width="120" alt="Profesionales sanitarios" src="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=240&h=150&q=80" /> |
| **Talla** | Tamaño de prenda que necesita un trabajador para cada tipo de uniforme. | <img width="120" alt="Ropa y prendas" src="https://images.unsplash.com/photo-1489987707025-afc232f7ea0f?auto=format&fit=crop&w=240&h=150&q=80" /> |
| **Tarjeta** | Tarjeta identificativa digital asociada al trabajador, que se utiliza para registrar la entrada y salida. | <img width="120" alt="Tarjeta identificativa" src="https://img.freepik.com/vector-premium/plantilla-tarjeta-identificacion-empleado-empresa-corporativa-moderna-creativa_630554-31.jpg?w=2000" /> |
| **Trabajador** | Persona que ejerce en el hospital y sobre la que se almacena información relativa a su trabajo, ausencias, permisos, vacaciones, fichajes, uniformes, etc. | <img width="120" alt="Profesional sanitario" src="https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=240&h=150&q=80" /> |
| **Turno rotatorio** | Sistema de turnos que va rotando entre los trabajadores y condiciona, entre otras cosas, la elección de determinados días festivos. | <img width="120" alt="Organización de turnos rotatorios" src="https://static.vecteezy.com/system/resources/previews/020/217/982/non_2x/staff-job-rotation-in-people-management-human-resources-to-manage-to-recruit-new-people-for-replacement-concept-businessman-new-hire-entering-office-while-other-resigned-for-new-job-paper-cut-style-vector.jpg" /> |
| **Uniforme** | Ropa de trabajo dada al personal. Se tienen casacas, pantalones, politos, chalecos y camisas. | <img width="120" alt="Uniforme de trabajo" src="https://sazindumentaria.com.ar/img/productos/uniformes-de-limpieza-2.jpg" /> |
| **Vacaciones** | Periodo en el que un empleado deja de acudir al trabajo para disfrutar varios días de descanso. Existe un sistema rotativo y se pueden solicitar cambios. | <img width="120" alt="Destino vacacional" src="https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=240&h=150&q=80" /> |
## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01 Gestionar la información de los empleados

Como responsable de planificación, quiero controlar la información de mi plantilla, y poder gestionarla de manera cómoda y eficiente.

#### R.G.02 Gestionar turnos de trabajo

Como responsable de planificación, quiero organizar y consultar los turnos de trabajo de los empleados, teniendo en cuenta sus puestos, descansos y ausencias, para garantizar la cobertura de todas las áreas del hospital.

#### R.G.03 Gestionar las ausencias y solicitudes de los empleados

Como encargado del personal, quiero controlar las ausencias, los permisos, las vacaciones y las solicitudes de los trabajadores, para mantener actualizada la planificación y facilitar la gestión diaria de la plantilla.

### 3.2. Usuarios del sistema

El sistema está dirigido hacia:

🔴 Encargados de personal<br>
🔴 Responsables de planificación<br>
🔴 Responsables de calidad<br>
🔴 Encargados del material<br>

Y, en general, para todo aquel que tenga personas a su cargo.
## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01. Consultar la situación diaria de la plantilla

Como encargado del personal, quiero consultar la situación de todos los trabajadores en una fecha, para saber quién trabaja, quién descansa y quién falta.

##### *Prueba de aceptación*

- Aparecen todos los trabajadores con su situación (trabajado, descanso, permiso, vacaciones, baja, etc.)
- Cada trabajador aparece con una única situación (R.N.01)

#### R.F.02. Listar los trabajadores disponibles en una fecha

Como responsable de planificación, quiero listar los trabajadores disponibles (ni ausentes ni en descanso) en una fecha para decidir a quién puedo asignar a un puesto.

##### *Prueba de aceptación*

- Un trabajador de vacaciones, de baja, con permiso, con licencia,o de descanso no aparece.
- Quien está ausente (permiso, licencia, vacaciones, baja, descanso) no puede tener asignado un puesto ese día.

#### R.F.03. Consultar la asignación por área 

Como responsable de calidad, quiero consultar quién ocupa cada área, en un turno determinado, para comprobar que el hospital tiene el personal organizado.

##### *Prueba de aceptación*

- Aparecen todas las áreas con sus trabajadores y el refuerzo diferenciado.

#### R.F.04. Listar los puestos sin cubrir

Como responsable de planificación, quiero listar las áreas que quedan sin cubrir en un turno concreto para buscar quien los ocupe antes de que el hospital se quede sin personal.

##### *Prueba de aceptación*

- Si cocina solo tiene un trabajador, aparece con el área sin cubrir.
- Si todo está cubierto, el listado está vacío.
- Se debe aplicar la regla de negocio R.N.02.

#### R.F.05. Consultar día concreto

Como responsable de planificación, quiero poder consultar un día concreto, para ver la planificación de la plantilla.

##### *Prueba de aceptación*

- Los festivos aparecen marcados.
- Se debe aplicar la regla de negocio R.N.01.

#### R.F.06. Consultar la ficha y los permisos pendientes de un trabajador

Como encargado del personal, quiero consultar la ficha de un trabajador con sus permisos solicitados, disfrutados y pendientes para saber qué días puede coger ya y cuáles le faltan.

##### *Prueba de aceptación*

- Con 14 permisos por festivos y 5 disfrutados, quedan 9 hasta final de año.
- Se deben aplicar las reglas de negocio R.N.03 y R.N.04.

#### R.F.07. Listar las solicitudes pendientes

Como encargado del personal, quiero listar las solicitudes de descanso y de cambio de vacaciones no concedidos para decidir cuáles puedo dar.

##### *Prueba de aceptación*

- Una solicitud pendiente aparece con el trabajador, el tipo y la fecha.
- Una solicitud aceptada o rechazada no aparece.
- Se debe aplicar la regla de negocio R.N.07 y R.N.08.

#### R.F.08. Consultar el cuadrante de vacaciones y los sustitutos necesarios

Como responsable de planificación, quiero consultar mes a mes, quién se va de vacaciones y cuántos sustitutos necesito para contratarlos a tiempo.

##### *Prueba de aceptación*

- Cada mes muestra los trabajadores de vacaciones y el número de sustitutos.
- Quien este año tiene julio aparece con agosto el año siguiente, y viceversa.
- Se deben aplicar las reglas de negocio R.N.06, R.N.08 y R.N.09.

#### R.F.09. Consultar los fichajes y las horas de un trabajador

Como responsable de calidad, quiero consultar los fichajes, y las horas acumuladas para controlar que no se trabaja ni más ni menos de lo establecido.

##### *Prueba de aceptación*

- Las horas acumuladas coinciden con la suma de los fichajes.
- Se deben aplicar las reglas de negocio R.N.10.

#### R.F.10. Listar las faltas injustificadas

Como encargado del personal, quiero listar las faltas injustificadas de un periodo para anotarlas en el estadillo.

##### *Prueba de aceptación*

- Una ausencia sin causa justificada aparece como falta.
- Se debe aplicar la regla de negocio R.N.11.

#### R.F.11. Consultar los uniformes que hay que pedir

Como encargado del material, quiero consultar cuántos uniformes pedir por tipo de prenda y talla, con previsión para sustitutos para solicitarlos correctamente.

##### *Prueba de aceptación*

- Si tres trabajadores usan ropa de talla M, aparecen 3 equipajes de talla M más la previsión.
- El resultado se desglosa por tipo de prenda.

#### R.F.12. Consultar el estadillo mensual

Como encargado del personal, quiero consultar el estadillo de un mes con la situación de cada trabajador cada día para enviar a la oficina el documento oficial.

##### *Prueba de aceptación*

- Cada día aparece con su código oficial (V, P, L, T, D, F, B)
- Se deben aplicar las reglas de negocio R.N.11 y R.N.12.
- Los códigos del estadillo son valores derivados y no se almacenan como atributos independientes.

#### R.F.13. Consultar los festivos de cada trabajador

Como encargado del personal, quiero consultar los festivos en los que ha ejercido cada trabajador.

##### *Prueba de aceptación*

- Si un empleado ha trabajado dos festivos, se muestran esos dos festivos y no otros.

#### 4.1.1. Requisitos de información

##### R.I.01. Trabajador y contrato

Como encargado del personal, quiero almacenar el nombre, apellidos, DNI, tallas, y tipo (fijo, temporal, sustituto o refuerzo) de cada trabajador, con sus contratos (fecha de inicio y de fin) para saber con quién cuento y hasta cuándo.

##### *Prueba de aceptación*

- No se puede registrar un trabajador sin DNI ni dos con el mismo DNI.
- No se acepta un contrato con fecha de fin anterior a la de inicio.
- Un trabajador puede tener varios contratos a lo largo del tiempo, y cada contrato pertenece a un único trabajador.

##### R.I.02. Área de trabajo

Como responsable de planificación, quiero almacenar las áreas (cocina, maternal, infantil y traumatología) con el número de trabajadores necesarios cada noche, y la persona de refuerzo para saber cuántos trabajadores necesito.

##### *Prueba de aceptación*

- Cocina necesita 2 trabajadores, maternal 2, infantil 1 y traumatología 2.

##### R.I.03. Situación laboral diaria

Como encargado del personal, quiero almacenar la situación de cada trabajador cada día (vacaciones, permiso, licencia, trabajado,descanso, falta o baja) para controlar quién acude a trabajar y quién no.

##### *Prueba de aceptación*

- No se puede registrar una situación sin fecha.
- Un trabajador no puede tener dos situaciones distintas el mismo día.

##### R.I.04. Asignación de un área

Como encargado del personal, quiero almacenar en qué área ejerce su trabajo cada trabajador cada día que trabaja, con su hora de entrada y de salida.

##### *Prueba de aceptación*

- Un trabajador no puede ser asignado a dos puestos la misma noche.
- El área se asocia al día trabajado del trabajador (situación de trabajo), no directamente al trabajador.

##### R.I.05. Día festivo

Como responsable de planificación, quiero almacenar los festivos del año para organizar a los trabajadores y los permisos.

##### *Prueba de aceptación*

- No pueden existir dos festivos en la misma fecha.
- Un festivo puede generar permisos a varios trabajadores, pero cada permiso se genera por un único festivo.
- Un día trabajado puede coincidir con un festivo (festivo trabajado), y un festivo puede ser trabajado por varios trabajadores.

##### R.I.06. Ficha y permisos

Como responsable de planificación, quiero almacenar los permisos anuales de cada trabajador (festivos, libre disposición, domingo libre), con la fecha de solicitud y la de disfrute, para distinguir lo que pide de lo que realmente coge.

##### *Prueba de aceptación*

- Se puede registrar un permiso solicitado sin fecha de disfrute.
- No se acepta una fecha de disfrute anterior a la de solicitud.

##### R.I.07. Licencia

Como responsable de planificación, quiero almacenar las licencias con su grado(familiar de primer o segundo grado, o propia), fecha de inicio y días para registrar las ausencias justificadas por ley.

##### *Prueba de aceptación*

- No se acepta una licencia sin grado.
- Un trabajador puede tener varias licencias en el mismo año.
- Una baja o una licencia sin duración indicada dura un día (R.N.13).

##### R.I.08. Vacaciones 

Como responsable de planificación, quiero almacenar las vacaciones de cada trabajador.

##### *Prueba de aceptación*

- No pueden solaparse dos periodos de vacaciones del mismo trabajador.
- Se conservan las vacaciones de años anteriores.

##### R.I.09. Solicitud

Como encargado del personal, quiero almacenar las solicitudes de descanso y de cambio de vacaciones con su estado (pendiente, aceptada o rechazada) para saber como he de gestionarme.

##### *Prueba de aceptación*

- Una solicitud nueva queda pendiente.
- Se puede cambiar su estado a aceptada o rechazada.

##### R.I.10. Tarjeta y fichaje

Como encargado del personal, quiero almacenar la tarjeta de cada trabajador, sus fichajes con hora de entrada y de salida, y el cúmulo de horas, para controlar las horas trabajadas.

##### *Prueba de aceptación*

- Una tarjeta pertenece a un único trabajador.
- No se acepta una hora de salida anterior a la de entrada.

#### 4.1.2. Reglas de negocio

##### R.N.01. Una única situación por trabajador y día

Un trabajador solo puede tener una situación laboral en una fecha concreta, aunque muchas a lo largo de su vida.

##### *Prueba de aceptación*

- Si un trabajador está de descanso, vacaciones, permiso, licencia, baja o falta un día, no se le puede registrar un fichaje ese día.

##### R.N.02. Cobertura nocturna mínima

Cada noche deben estar cubiertas todas las áreas: 2 trabajadores en cocina, 2 en maternal, 1 en infantil y 2 en traumatología, más una persona de refuerzo que ocupa el puesto que quede vacío.

##### *Prueba de aceptación*

- El 03/04/2026, con 2 trabajadores en cocina y 3 en maternal (uno de ellos de refuerzo), el listado de puestos sin cubrir muestra infantil (falta 1) y traumatología (faltan 2).

##### R.N.03. Solicitud previa

Para poder disfrutar un permiso, cambiar la fecha de las vacaciones, o darse de baja, primero hay que solicitarlo.

##### *Prueba de aceptación*

- No se puede registrar el día disfrutado de un permiso cuya solicitud está pendiente o rechazada.

##### R.N.04. Permisos anuales

Cada trabajador dispone de 14 permisos anuales a disfrutar, y a cambio, ha de trabajar 14 festivos.

##### *Prueba de aceptación*

- La suma de permisos disfrutados y pendientes de un trabajador nunca supera 14.
- Un trabajador sin permisos pendientes no puede disfrutar ninguno más.

##### R.N.05. Duración de las licencias

Por ley, las licencias duran 5 días (primer grado), 3 días (segundo grado) o 1 día (motivos propios). No hay límite anual.

##### *Prueba de aceptación*

- Una licencia de primer grado que empieza el 11/11/2026 termina el 15/11/2026.
- No se acepta un grado 1 con una duración distinta de 5 días.

##### R.N.06. Rotación de las vacaciones

Las vacaciones rotan cada año: julio, agosto, septiembre y vuelta a empezar. Las nuevas incorporaciones, por defecto, comenzarán con sus vacaciones en julio.

##### *Prueba de aceptación*

- Quien tuvo vacaciones en julio de 2025 las tiene en agosto en 2026.
- Un trabajador sin vacaciones anteriores las tiene en julio.

##### R.N.07. Solicitudes por aplicación

Los días de descanso y los cambios de vacaciones se solicitan por la aplicación.

##### *Prueba de aceptación*

- Una solicitud registrada sin estado queda pendiente y aparece en el listado de solicitudes pendientes.

##### R.N.08. Cambios en las vacaciones

Un cambio de vacaciones solo se anota en el cuadrante si se aprueba.

##### *Prueba de aceptación*

- Un cambio de vacaciones a agosto que está pendiente no aparece en el cuadrante; una vez aceptado, el trabajador aparece en agosto.

##### R.N.09. Sustitución de vacaciones

Los huecos de los trabajadores que están de vacaciones se cubren con sustitutos contratados.

##### *Prueba de aceptación*

- Si en un mes hay tres trabajadores de vacaciones, el cuadrante indica tres sustitutos para ese mes.

##### R.N.10. Fichaje obligatorio

Todo trabajador debe fichar su entrada y salida con su propia tarjeta, por imposición legal.

##### *Prueba de aceptación*

- Cada fichaje queda asociado a un único trabajador y a su día trabajado.
- Un trabajador no puede tener dos fichajes la misma noche.
- No se puede borrar un trabajador que tiene fichajes.

##### R.N.11. Faltas injustificadas

La ausencia o salida anticipada injustificada se anota como falta en el estadillo.

##### *Prueba de aceptación*

- Una falta registrada el 10/04/2026 aparece con F en el estadillo de abril y en el listado de faltas.

##### R.N.12. Códigos del estadillo

Los códigos del estadillo son: V (vacaciones), P (permiso), L (licencia), T (trabajo), D (descanso), F (falta), B (baja).

##### *Prueba de aceptación*

- Cada situación aparece en el estadillo con su código: un día trabajado con T, un descanso con D, una baja con B, etc.

##### R.N.13. Duración por defecto

Si no se indica la duración de una baja o de una licencia, se entiende que corresponde a un día.

##### *Prueba de aceptación*

- Una baja registrada sin duración empieza y termina el mismo día.

### 4.2. Mapa de historias de usuario

Las historias de usuario se organizan atendiendo a las principales actividades del sistema y las responsabilidades de cada encargado.

| Actividad | Historia de usuario | Requisitos asociados |
|---|---|---|
| **Planificar la plantilla** | Como encargado de personal, quiero consultar la situación diaria de los trabajadores para conocer quién trabaja, quién descansa y quién está ausente. | RF.01, RI.01, RI.03, RI.06, RI.07, RI.08 |
| **Planificar la plantilla** | Como responsable de planificación, quiero consultar los trabajadores disponibles, los puestos sin cubrir y la planificación de un día concreto para organizar correctamente los turnos. | RF.02, RF.04, RF.05, RI.01, RI.02, RI.03, RI.04, RI.05, RI.06, RI.07, RI.08 |
| **Planificar la plantilla** | Como responsable de calidad, quiero consultar la asignación de trabajadores por área y turno para comprobar que el personal está correctamente distribuido. | RF.03, RI.01, RI.02, RI.03, RI.04 |
| **Gestionar permisos** | Como encargado de personal, quiero consultar las fichas de los trabajadores, sus permisos y las solicitudes pendientes para gestionar los permisos y descansos solicitados. | RF.06, RF.07, RI.01, RI.05, RI.06, RI.07, RI.08, RI.09 |
| **Gestionar vacaciones** | Como responsable de planificación, quiero consultar el cuadrante de vacaciones y las necesidades de sustitución para garantizar la cobertura de los puestos de trabajo. | RF.08, RI.01, RI.08, RI.09 |
| **Controlar horas** | Como responsable de calidad, quiero consultar los fichajes y las horas acumuladas de los trabajadores para comprobar el cumplimiento de la jornada laboral. | RF.09,RI.01, RI.04, RI.10 |
| **Controlar asistencia** | Como encargado de personal, quiero consultar las faltas injustificadas y los festivos trabajados por cada empleado para mantener actualizado el control de asistencia. | RF.10, RF.13, RI.03, RI.04, RI.05, RI.10 |
| **Gestionar uniformes** | Como encargado de material, quiero consultar los uniformes necesarios por tipo de prenda y talla para realizar correctamente los pedidos, incluyendo una previsión para los sustitutos. | RF.11, RI.01, RI.08 |
| **Gestionar estadillo** | Como encargado de personal, quiero consultar el estadillo mensual con la situación laboral de cada trabajador para preparar el documento que se envía a la oficina. | RF.12, RI.01, RI.03, RI.06, RI.08 |



### 4.3. Requisitos no funcionales 

**R.N.F. 01 Compatibilidad con MariaDB**  
Como responsable de planificación quiero que el sistema funcione sobre un servidor MariaDB para cumplir los requisitos técnicos del proyecto.

**R.N.F.02 Seguridad y protección de datos**
Como encargado de personal quiero que el sistema garantice la confidencialidad de la información de los empleados para impedir el acceso a los datos personales y laborales por parte de personas no autorizadas.

**R.N.F.03 Mantenibilidad**
Como responsable de calidad quiero que el sistema esté organizado de forma óptima para facilitar la corrección de errores, el mantenimiento y la incorporación de nuevas funcionalidades en el futuro.

**R.N.F.04 Disponibilidad**
Como responsable de planificación quiero que el sistema esté operativo y sea accesible durante el horario laboral para poder trabajar sin interrupciones.

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![alt text](image-2.png)

### 5.2. Escenarios de prueba
**Escenario 1. Asignación de trabajadores a áreas y control de horas.**

![alt text](image.png)

Descripción textual:

Se desea comprobar el funcionamiento de la asignación de los días trabajados a las diferentes áreas del centro y el registro de las jornadas laborales mediante tarjetas identificativas.

Para ello, se dispone de un área denominada «Maternal», que necesita 2 trabajadores cada noche (n_trabajadores_necesarios). La noche del 3 al 4 de abril de 2026 ejercen su trabajo en ella tres empleados: Manuel López López, Daniel Márquez Gómez y Celia Pineda Gázquez, que son, respectivamente, fijo, refuerzo y sustituto.

El área no se relaciona directamente con los trabajadores, sino con la situación laboral de cada uno ese día: cada trabajador tiene una situación de trabajo (con su fecha de inicio) que se desempeña en el área. Cada uno de esos días trabajados lleva asociada su tarjeta, en la que se registra la fecha y hora de entrada y de salida.

El objetivo de este escenario es comprobar que cada día trabajado está asociado a su área correspondiente, que cada uno dispone de su propia tarjeta y que quedan registradas correctamente las fechas y horas de entrada y salida.

Además, se comprueba que la información relativa a los permisos disfrutados y pendientes de cada trabajador se almacena correctamente.


**Escenario 2. Gestión de solicitudes y situaciones laborales de trabajadores**

![Diagrama de objetos. Situación](/Imágenes/Diagrama%20Situación.png)

Descripción textual:

Se desea comprobar la gestión de las solicitudes realizadas por los trabajadores y su relación con las diferentes situaciones laborales contempladas en el sistema.

Para ello, se considera al trabajador José Antonio Morante Pérez, quien tiene asignadas distintas situaciones laborales a lo largo de su relación con el centro.

En primer lugar, realiza una solicitud de permiso por motivos personales, indicando como motivo la asistencia al cumpleaños de su hijo. La solicitud es aceptada y queda registrada la fecha en la que se disfruta el permiso.

Posteriormente, realiza otra solicitud por accidente laboral, que también es aceptada, aunque no dispone de una fecha de disfrute como tal debido a que es un periodo de 10 días que empiezan el
26 de Octubre de 2026.

Luego, se contemplan otras situaciones laborales del trabajador, como una licencia por intervención quirúrgica de un familiar, con una duración de cinco días que comienza el 11 de noviembre de 2026, y una situación de trabajo realizada en un día festivo (festivo trabajado, la Asunción de la Virgen). Además, el permiso del 10 de noviembre se ha generado a partir del festivo «Día de Andalucía».

El objetivo es comprobar que las solicitudes quedan asociadas al trabajador correspondiente, que se registra su estado y que las diferentes situaciones laborales se representan mediante sus respectivas especializaciones.

También se pretende comprobar la distinción entre situaciones solicitables y no solicitables, así como la asociación de determinados trabajos con los días festivos y de cada permiso con el único festivo que lo genera.


**Escenario 3. Gestión de contratos y uniformes**


![Diagrama de objetos. Uniforme](/Imágenes/Diagrama%20Uniforme.png)

Descripción textual:

Se desea comprobar la gestión de los contratos laborales y la asignación de uniformes a los trabajadores.

Para ello, se considera a la trabajadora Carmen García Trujillo, que es trabajadora de tipo sustituto y ha tenido dos contratos: uno del 1 de julio de 2025 al 31 de julio de 2025 y otro del 1 de julio de 2026 al 31 de julio de 2026.

Además, la trabajadora tiene asignados dos uniformes de talla M: uno de tipo polo y otro de tipo chaleco.

El objetivo de este escenario es comprobar que cada contrato contiene correctamente sus fechas de inicio y finalización, que está asociado a su trabajador correspondiente, que un trabajador puede tener varios contratos y que un trabajador puede disponer de varios uniformes.

También se comprueba que cada uniforme almacena su talla y tipo correspondiente.


## 6. Matrices de trazabilidad
| Requisito | Trabajador | Asociación Trabajador | Restricción Trabajador | Área | Asociación Área | Restricción Área | Contrato | Asociación Contrato | Restricción Contrato | Situación | Asociación Situación | Restricción Situación | Solicitud | Asociación Solicitud | Restricción Solicitud | Tarjeta | Asociación Tarjeta | Restricción Tarjeta | Uniforme | Asociación Uniforme | Restricción Uniforme | Festivo | Asociación Festivo | Restricción Festivo | Solicitable | Asociación Solicitable | Restricción Solicitable | Vacaciones | Asociación Vacaciones | Restricción Vacaciones | Permiso | Asociación Permiso | Restricción Permiso | Baja | Asociación Baja | Restricción Baja | Trabajo | Asociación Trabajo | Restricción Trabajo | Descanso | Asociación Descanso | Restricción Descanso | Falta | Asociación Falta | Restricción Falta | Licencia | Asociación Licencia | Restricción Licencia | Grado | Asociación Grado | Restricción Grado |
|-----------|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RF.01 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |
| RF.02 | X | X | X | X | X | X |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |
| RF.03 | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.04 | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.05 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.06 | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.07 | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.08 | X | X | X | X | X | X |  |  |  | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.09 | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.10 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |
| RF.11 | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF.12 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |
| RF.13 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.01 | X | X | X |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.02 | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.03 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |
| RI.04 | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.05 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.06 | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.07 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X |
| RI.08 | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.09 | X | X | X |  |  |  |  |  |  | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI.10 | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.01 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |
| RN.02 | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.03 | X | X | X |  |  |  |  |  |  | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.04 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.05 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X |
| RN.06 | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.07 | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.08 | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.09 | X | X | X | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.10 | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |
| RN.11 | X | X | X |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |
| RN.12 |  |  |  |  |  |  |  |  |  | X | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X | X |  |  |  |
| RN.13 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  | X |  |  |  |  |  |  |  |  |  | X |  | X |  |  |  |


## 7. Modelo relacional en 3FN

**Leyenda**

- **PK**: clave primaria.
- **FK→Relación**: clave ajena que referencia a la clave primaria de la relación.
- **UNIQUE**: valor único. Cuando afecta a varios atributos se escribe `UNIQUE(a, b)`.
- **NULL**: el atributo admite valores nulos. Todos los demás atributos son **NOT NULL**.


<br><br>


**Entidades**

```
Trabajadores(
    trabajadorId PK,
    nombre,
    apellidos,
    dni UNIQUE,
    tipoTrabajador,
    nPermisosDisfrutados NULL,
    nPermisosPendientes NULL
)

Contratos(
    contratoId PK,
    fechaInicio,
    fechaFin NULL,
    trabajadorId FK→Trabajadores
)

Uniformes(
    uniformeId PK,
    talla,
    tipoUniforme,
    trabajadorId FK→Trabajadores NULL
)

Areas(
    areaId PK,
    nombre UNIQUE,
    nTrabajadoresNecesarios
)

Festivos(
    festivoId PK,
    nombre,
    dia UNIQUE
)

Grados(
    gradoId PK,
    numero,
    duracion
)
```

**Jerarquía Situación, Solicitable y situaciones que no entran en Solicitables**

```
Situaciones(
    situacionId PK,
    fechaInicio
)

Solicitables(
    situacionId PK FK→Situaciones
)

Vacaciones(
    situacionId PK FK→Solicitables,
    mes
)

Permisos(
    situacionId PK FK→Solicitables,
    festivoId FK→Festivos
)

Bajas(
    situacionId PK FK→Solicitables,
    duracion NULL
)

Descansos(
    situacionId PK FK→Situaciones
)

Faltas(
    situacionId PK FK→Situaciones
)

Licencias(
    situacionId PK FK→Situaciones,
    motivo,
    gradoId FK→Grados
)

Trabajos(
    situacionId PK FK→Situaciones,
    festivoId FK→Festivos NULL
)
```

**Clases asociativas**

```
Solicitudes(
    solicitudId PK,
    diaSolicitado,
    estadoSolicitud,
    diaDisfrutado NULL,
    motivoSolicitud,
    situacionId FK→Solicitables,
    trabajadorId FK→Trabajadores
)

Tarjetas(
    tarjetaId PK,
    fechaEntrada,
    fechaSalida,
    horaEntrada,
    horaSalida,
    situacionId FK→Trabajos,
    trabajadorId FK→Trabajadores,
    areaId FK→Areas
)
```

**Relaciones de asociaciones [N..M]**

```
TrabajadoresFaltas(
    trabajadoresFaltasId PK,
    trabajadorId FK→Trabajadores,
    situacionId FK→Faltas
)

TrabajadoresDescansos(
    trabajadoresDescansosId PK,
    trabajadorId FK→Trabajadores,
    situacionId FK→Descansos
)

TrabajadoresLicencias(
    trabajadoresLicenciasId PK,
    trabajadorId FK→Trabajadores,
    situacionId FK→Licencias
)

TrabajosAreas(
    trabajosAreasId PK,
    situacionId FK→Trabajos,
    areaId FK→Areas
)
```


### 7.1.  Justificación de la estrategia de transformación de jerarquías

Para la transformación de nuestro modelo conceptual en un modelo relacional, hemos optado por crear una relación para cada clase dentro de las jerarquías.<br>
Esta metodología es la que nos ofrece un mejor control y seguimiento de la información dentro de nuestra base de datos. Al compartir el mismo ID la clase principal que las subclases, se facilita la búsqueda de información. Y al estar cada una encapsulada, las demás relaciones podrán estar unidas únicamente a la información necesaria, y obviar el resto, evitando errores.<br>
Entre otras opciones barajadas, estaban crear una relación por cada subclase concreta, la cual descartamos por tener jerarquías anidadas. Con esta simplificación, resultaba más costoso poder acceder y trabajar con clases intermedias, y de estas dependían muchas otras relaciones.<br>
Otra opción fue crear una única relación para toda la jerarquía. Esta opción era la más simple de implementar, pero la que más recursos requería. Al resultar en una relación con una intención muy variada, en la que pocos atributos eran compartidos entre las subclases de las que provenían, preveíamos que la mayoría de estos campos iban a estar vacíos, dándonos una base de datos muy dispersa.

## 8. Matriz de trazabilidad MC/SQL

**Tablas**

| Elemento SQL | Trabajador | Contrato | Uniforme | Área | Festivo | Situación | Solicitud | Tarjeta | Requisitos |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---|
| TABLA-1 Trabajadores | X | | | | | | | | RI.01 |
| TABLA-2 Contratos | X | X | | | | | | | RI.01 |
| TABLA-3 Uniformes | X | | X | | | | | | RF.11 |
| TABLA-4 Areas | | | | X | | | | | RI.02, RN.02 |
| TABLA-5 Festivos | | | | | X | | | | RI.05 |
| TABLA-6 Grados | | | | | | X | | | RI.07, RN.05 |
| TABLA-7 Situaciones | | | | | | X | | | RI.03, RN.01 |
| TABLA-8 Solicitables | | | | | | X | | | RN.03 |
| TABLA-9 Vacaciones | | | | | | X | | | RI.08, RN.06 |
| TABLA-10 Permisos | | | | | X | X | | | RI.06, RN.04 |
| TABLA-11 Bajas | | | | | | X | | | RN.13 |
| TABLA-12 Descansos | | | | | | X | | | RI.03 |
| TABLA-13 Faltas | | | | | | X | | | RN.11 |
| TABLA-14 Licencias | | | | | | X | | | RI.07, RN.05 |
| TABLA-15 Trabajos | | | | | X | X | | | RI.04, RF.13 |
| TABLA-16 Solicitudes | X | | | | | X | X | | RI.09, RN.07, RN.08 |
| TABLA-17 Tarjetas | X | | | X | | X | | X | RI.10, RN.10 |
| TABLA-18 TrabajadoresFaltas | X | | | | | X | | | RF.10, RN.11 |
| TABLA-19 TrabajadoresDescansos | X | | | | | X | | | RI.03 |
| TABLA-20 TrabajadoresLicencias | X | | | | | X | | | RI.07 |
| TABLA-21 TrabajosAreas | | | | X | | X | | | RI.04 |

**Triggers**

| Elemento SQL | Trabajador | Contrato | Uniforme | Área | Festivo | Situación | Solicitud | Tarjeta | Requisitos |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---|
| TRIG-1 tContratosFechasAntesInsertar | | X | | | | | | | RI.01 |
| TRIG-2 tContratosFechasAntesActualizar | | X | | | | | | | RI.01 |
| TRIG-3 tTarjetasValidacionAntesInsertar | X | | | | | X | | X | RI.04, RI.10 |
| TRIG-4 tTarjetasValidacionAntesActualizar | X | | | | | X | | X | RI.04, RI.10 |
| TRIG-5 tTrabajadoresPermisosAntesInsertar | X | | | | | | | | RN.04 |
| TRIG-6 tTrabajadoresPermisosAntesActualizar | X | | | | | | | | RN.04 |
| TRIG-7 tSolicitudesPermisoAntesInsertar | | | | | | X | X | | RN.03 |
| TRIG-8 tSolicitudesPermisoAntesActualizar | | | | | | X | X | | RN.03 |
| TRIG-9 tSolapamientoTarjetaAntesInsertar | X | | | | | X | | X | RN.01, RF.02 |
| TRIG-10 tSolapamientoTarjetaAntesActualizar | X | | | | | X | | X | RN.01, RF.02 |

**Restricciones**

| Elemento SQL | Trabajador | Contrato | Uniforme | Área | Festivo | Situación | Solicitud | Tarjeta | Requisitos |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---|
| CONST-1 Trabajadores: dni NOT NULL UNIQUE | X | | | | | | | | RI.01 |
| CONST-2 Trabajadores: CHECK tipoTrabajador | X | | | | | | | | RI.01 |
| CONST-3 Trabajadores: CHECK permisos ≤ 14 | X | | | | | | | | RN.04 |
| CONST-4 Contratos: CHECK fechaFin ≥ fechaInicio | | X | | | | | | | RI.01 |
| CONST-5 Uniformes: CHECK tipoUniforme | | | X | | | | | | RF.11 |
| CONST-6 Areas: nombre UNIQUE, CHECK nTrabajadoresNecesarios > 0 | | | | X | | | | | RI.02 |
| CONST-7 Festivos: dia UNIQUE | | | | | X | | | | RI.05 |
| CONST-8 Grados: CHECK grado y duración | | | | | | X | | | RN.05 |
| CONST-9 Vacaciones: CHECK mes | | | | | | X | | | RN.06 |
| CONST-10 Bajas: duracion DEFAULT 1, CHECK > 0 | | | | | | X | | | RN.13 |
| CONST-11 Licencias: gradoId NOT NULL | | | | | | X | | | RI.07 |
| CONST-12 Permisos: festivoId NOT NULL | | | | | X | X | | | RI.05 |
| CONST-13 Solicitudes: estadoSolicitud DEFAULT 'pendiente', CHECK | | | | | | | X | | RI.09 |
| CONST-14 Solicitudes: CHECK diaDisfrutado ≥ diaSolicitado | | | | | | | X | | RI.06 |
| CONST-15 Tarjetas: CHECK salida posterior a entrada | | | | | | | | X | RI.10 |
| CONST-16 Tarjetas: UNIQUE(trabajadorId, situacionId) | X | | | | | X | | X | RI.04 |

## 9. Scripts

- [1.scripts_tablas_restricciones.sql](1.scripts_tablas_restricciones.sql)
- [2.scripts_funciones_procedimientos.sql](2.scripts_funciones_procedimientos.sql)
- [3.scripts_cursores_consultas.sql](3.scripts_cursores_consultas.sql)
- [4.scripts_triggers.sql](4.scripts_triggers.sql)
- [5.script_poblado_tablas.sql](5.script_poblado_tablas.sql)

## Referencias

**Material de la asignatura**
- Apuntes y transparencias de Introducción a la Ingeniería del Software y los Sistemas de Información I (IISSI-1), Universidad de Sevilla, curso 2026/27.
- Norma del proyecto de IISSI-1 ([NORMA.md](NORMA.md)).

**Información del cliente**
- Entrevista con el encargado de limpieza del turno de noche del Hospital Universitario Virgen del Rocío ([Transcripción](Anexo/Transcripción.md)).
- Documentos aportados por el cliente: estadillo, tallas, zonas de trabajo por mes y días festivos por empleado (carpeta [Imágenes](Imágenes/)).

**Documentación técnica**
- MariaDB Knowledge Base. CREATE PROCEDURE: https://mariadb.com/kb/en/create-procedure/
- MariaDB Knowledge Base. CREATE FUNCTION: https://mariadb.com/kb/en/create-function/
- MariaDB Knowledge Base. CREATE TRIGGER: https://mariadb.com/kb/en/create-trigger/
- MariaDB Knowledge Base. Cursors: https://mariadb.com/kb/en/programmatic-compound-statements-cursors/

**Herramientas**
- draw.io: diagramas UML de clases y de objetos.
- Visual Studio Code: edición de los scripts y del README.
- GitHub: gestión del proyecto y control de versiones.

**Uso de herramientas de IA**
- Se ha utilizado un asistente de IA (Claude) como apoyo para generar código, concretamente del script de funciones y procedimientos, así como para la inserción de datos en el script de poblado de tablas (Scripts 2 y 5). Además, se ha empleado inteligencia artificial como herramienta para refactorizar y consultar la documentación.

**Imágenes del glosario**
- Unsplash (https://unsplash.com), iStock, Freepik y otras fuentes web, enlazadas en cada imagen del glosario.