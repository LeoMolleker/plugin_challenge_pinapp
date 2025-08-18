# challenge_pinapp

Plugin realizado con el proposito de resolver el challenge técnico para pinapp.
Este plugin obtiene los comentarios de un post a través de una [API](https://jsonplaceholder.typicode.com/comments?postId=1),
estos mismos se despliegan al clickear un post.

## Dependencias utilizadas

### Android
* **retrofit**
    * Librería que facilita la comunicación con la API definiendo interfaces para interactuar con ella.
* **gson**
    * Convierte las respuestas JSON en DTOs.
* **koin-android**
    * Utilizado para la inyección de dependencias y centralizar la creación de objetos.

###ios
* **Alamofire**
    * Libreria para realizar peticiones a una API.
* **Swinject**
    * Utilizado para la inyección de dependencias y centralizar la creación de objetos

