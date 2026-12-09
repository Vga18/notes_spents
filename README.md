# Notes_Spents

### ¿De que trata?

Notes_Spents es una aplicación mobil, desarrollado en flutter, donde puedes llevar un contro de tus gastos y ingresos, usando como base la idea de hacer unas notas de texto, teniendo a la mano el total de tus ingresos, ya sea sueldo, prestamo, tanda, ingredo extra. y del mismo modo el control de tus gastos, despensa, colegiatura, renta, agua, etc

Esto con el fin de tener a un contro financiero y poner organizarse para futuras compras o con base ello planear en tener una vida financiera mas estable

## Arquitectura usada
Al ser una simple aplicación que tiene como base una app de notas, se utilizo el patron MVVM (Modelo-Vista-MOdelo de Vista) para estructurar la aplicación, facilitando la logica de la app y la interfaz de usuario.

Tambien se implento la intección de dependencias y el patro repositorio para la organizar el acceso a datos y la logica de la app. Como manejador de estado se uso MobX para la app, destacando su facilidad de uso y organización

## Base de datos
Se uso MBaaS (Mobile Backend as a Service) como opcion para la implentación de base datos, con la infraestructura que brinda Superbase en su version gratuita, con ello se realizo una autentificación de usuario basica y la creacion de base de datos

## Widgets
![Login](assets/loginjpg.jpg)  --> ![balance](assets/balance.jpg) 

--> ![actives](assets/actives.jpg) --> ![actives_model](assets/actives_model.jpg)


--> ![spents](assets/spents.jpg) --> ![spents_model](assets/spents_model.jpg)

## Proximos pasos
Todavia la app presentas fallas ademas de mejoras muy significaticas como que implentar una opción para que, cuando se cree una nota de gasto se agrege un listado de los activos que se tiene y con ello a ese mismo restarlo,

Tambien se puedo conectar con las apis de los bancos y tener solo permisos de consulta para saber cuanto se tiene, claro que con ello debe tener una capa de seguridad mas estricta.

Tambien una mejorar la presentación de los widgets, etc. La app varias mejoras que se le puede hacer
