export async function postJson(path, body) {
  const response = await fetch(path, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(body),
  });

  if (!response.ok) {
    let message = `La API respondió con el código ${response.status}.`;

    try {
      const error = await response.json();
      message = error.mensaje ?? message;
    } catch {
      // Se conserva el mensaje HTTP si la respuesta no contiene JSON.
    }

    throw new Error(message);
  }

  return response.json();
}
