# Guía de publicación en itch.io

## Revisar entre los tres

Los roles salen del historial de Git. Revísenlos, igual que «Qué aprendimos» y «Público objetivo». La página no incluye la inspiración del juego ni el segundo apellido de Abraham Bravo; la rúbrica pide ambos.

## Formulario (ya aplicado en el borrador; queda como referencia)

Falta: subir los dos zip (y quitar la marca de navegador al `Archive.zip` antiguo), pegar el enlace de YouTube y cambiar a Public.

| Campo | Valor |
|---|---|
| Title | Resonance of the Dark |
| Project URL | resonance-of-the-dark |
| Short description / tagline | Enciende los altares, guarda silencio y escapa del cementerio antes de que te escuchen. |
| Classification | Games |
| Kind of project | HTML |
| Release status | Released |
| Pricing | **No payments** (la música es CC BY-NC) |
| Uploads | `builds/resonance_web.zip` → marcar **This file will be played in the browser** |
| Uploads | `builds/resonance_windows.zip` → marcar **Windows** |
| Embed options | Embed in page, **1280 × 720** |
| Frame options | **Fullscreen button**: sí · Mobile friendly: sí, orientación Landscape · SharedArrayBuffer: **no** (el build no usa hilos) |
| Description | Pegar `descripcion.html` con el botón `<>` del editor y sustituir cada `[IMAGEN: …]` / `[GIF: …]` por el archivo indicado |
| Genre | Survival |
| Tags | horror, stealth, first-person, low-poly, halloween, godot, 3d, singleplayer, spooky, survival-horror |
| AI generation disclosure | Sí: Code, Text & Dialog y Sounds |
| Cover image | `portada_630x500.png` |
| Gameplay video | Enlace de YouTube del tráiler |
| Screenshots | `capturas/01` a `11` |
| Community | Comments |
| Visibility | Draft primero; **Public** después de probar |

## Tema visual (Edit theme)

- Background `#0E0614` · Background 2 `#1A0D24` · Text `#E6DCEE` · Link / Button `#D9763A`
- Fuente del título: Georgia o una serif similar.

## Tráiler en YouTube

- Archivo: `trailer_resonance.mp4` (50.8 s, 1080p60).
- Título: `Resonance of the Dark - Tráiler`
- Descripción:

```
Terror y sigilo en primera persona. El silencio también te escucha.
Proyecto desarrollado en la clase de Diseño de Videojuegos, impartida por el Dr. José Luis David Bonilla Carranza, Centro Universitario de Ciencias Exactas e Ingenierías (CUCEI), Universidad de Guadalajara, 2026.

"Ascension Theme" by Jeremy Leaird-Koch is licensed under a CC BY-NC license. Source: https://jjbbllkk.itch.io/ Artist: https://rmr.media/
```

- Sin monetización. Visibilidad pública o no listada.
- El tráiler es gameplay real del motor. Un script movió al personaje y preparó cada escena. El fragmento táctil es la grabación del equipo en el teléfono (práctica 6).

## Prueba final

1. Abre la página en una ventana de incógnito y en el teléfono.
2. Entra como invitado, espera la cuenta regresiva y **haz clic: la cámara debe girar con el mouse**. Es lo único que no se pudo comprobar en un navegador automatizado.
3. Pulsa P, reanuda y comprueba que la cámara sigue respondiendo.
4. Toma la captura de la página publicada.

## Entregables

- Enlace de itch.io
- Repositorio: `https://github.com/abrahambravo1416/resonance-of-the-dark/tree/practica-final` (existe después de subir el tag)
- Captura de la página publicada
