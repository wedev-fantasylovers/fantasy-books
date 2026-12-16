export const API_URL = "http://localhost:3000";

export async function fetchUser(id) {
  const response = await fetch(`${API_URL}/users/${id}`);
  if (!response.ok) throw new Error("Failed to fetch user");
  return response.json();
}

export async function fetchBooks() {
  try {
    const response = await fetch(`${API_URL}/books`);

    if (!response.ok) {
      throw new Error("Failed to fetch books");
    }

    const data = await response.json();
    return data;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}

export async function fetchSingleBook(id) {
  try {
    const response = await fetch(`${API_URL}/books/${id}`);

    if (!response.ok) {
      throw new Error("Failed to fetch single book");
    }
    const data = await response.json();
    return data;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}

export async function fetchBookshelf(id) {
  try {
    const response = await fetch(`${API_URL}/users/${id}/bookshelf`);
    if (!response.ok) {
      throw new Error("Failed to fetch bookshelf");
    }
    const data = await response.json();
    return data;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}

export async function fetchCategories() {
  try {
    const response = await fetch(`${API_URL}/categories`);
    if (!response.ok) {
      throw new Error("Failed to fetch categories");
    }
    const data = await response.json();
    return data;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}
