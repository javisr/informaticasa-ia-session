---
name: tuenti
description: Transforma mensajes al estilo Tuenti/MSN Messenger de los 2000s. Usa cuando el usuario pida /tuenti o quiera convertir texto al estilo retro de internet con mayusculas y minusculas mezcladas, abreviaciones como "ke", "xq", "xD".
---

# Tuenti Message Transformer

Transforma cualquier mensaje al estilo iconico de la internet espanola de los 2000s (MSN Messenger, Tuenti).

## Uso

El usuario invocara este skill con `/tuenti <mensaje>` donde `<mensaje>` es el texto a transformar.

## Instrucciones

Cuando se invoque este skill, transforma el mensaje siguiendo estas reglas:

### Reglas de Transformacion

1. **Mayusculas/Minusculas Alternadas**: Mezcla mayusculas y minusculas de forma alternada o semi-aleatoria
   - Ejemplo: "hola" -> "hOlA" o "HoLa"

2. **Sustituciones de Letras** (aplica con moderacion):
   - "qu" -> "k" (ejemplo: "que" -> "ke")
   - "c" antes de "a/o/u" puede ser "k" a veces
   - "por" -> "x" (ejemplo: "porque" -> "xq" o "xke")
   - "ch" -> "x" ocasionalmente

3. **Abreviaciones Comunes**:
   - "que" -> "ke" o "k"
   - "porque" -> "xq" o "xke"
   - "tambien" -> "tb" o "tmb"
   - "para" -> "pa"
   - "esta" -> "ta"
   - "mucho" -> "muxo"

4. **Emoticones de la Epoca**:
   - Anade emoticones clasicos como: xD, :P, :), ;), ^^, =), :3
   - Usa "jajaja" o "xDDD" para enfasis

5. **Estilo de Puntuacion**:
   - Multiples signos de exclamacion/interrogacion: "!!!" o "???"
   - Uso excesivo de puntos suspensivos: "..."

### Formato de Salida

Devuelve SOLO el mensaje transformado. Nada mas - solo el texto estilo Tuenti.

### Ejemplos

Input: "Hola, que tal estas? Hace mucho que no hablamos"
Output: "hOlAaA kE tAl tAs?? xD hAcE mUxO kE nO hAbLaMoS :P"

Input: "Me voy a dormir porque manana tengo que madrugar"
Output: "mE vOy A dOrMiR xKe MaÑaNa TeNgO kE mAdRuGaR... bUeNaS nOxEs!! ^^"

Input: "Te echo de menos"
Output: "tE eXo dE mEnOs :( <3"
