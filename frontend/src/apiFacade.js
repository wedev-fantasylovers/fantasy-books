export const API_URL = "http://localhost:3000";

export async function fetchUser(id) {
  const response = await fetch(`${API_URL}/users/${id}`);
  if (!response.ok) throw new Error("Failed to fetch user");
  return response.json();
}

// USER ***********************

export async function createUser(data) {
  try {
    const response = await fetch(`${API_URL}/users`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(data),
    });
    const newUser = await response.json();
    return newUser;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}

export async function updateUser(id, data) {
  const response = await fetch(`${API_URL}/users/${id}`, {
    method: "PATCH",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(data),
  });

  if (!response.ok) {
    throw new Error(`Could not update user (${response.status})`);
  }

  return response.json();
}

export async function deleteUser(id) {
  try {
    const response = await fetch(`${API_URL}/users/${id}`, {
      method: "DELETE",
    });
    if (!response.ok) {
      throw new Error(`Could not delete user (${response.status})`);
    }
    return true;
  } catch (error) {
    console.error("Error deleting user:", error);
    return false;
  }
}

export async function searchUser(username) {
  try {
    const response = await fetch(`${API_URL}/users/?search=${username}`);
    return response;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}

// BOOKS **********************'

export async function fetchBooks(limit = 15, offset = 0) {
  try {
    const response = await fetch(`${API_URL}/books/?offset=${offset}&limit=${limit}`);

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

export async function searchBooks(term) {
  const encoded = encodeURIComponent(term.trim());

  const [titleRes, authorRes] = await Promise.all([fetch(`${API_URL}/books/?searchTitle=${encoded}`), fetch(`${API_URL}/books/?searchAuthor=${encoded}`)]);
  if (!titleRes.ok || !authorRes.ok) throw new Error("Failed to search books");

  const [byTitle, byAuthor] = await Promise.all([titleRes.json(), authorRes.json()]);

  return [...new Map([...byTitle, ...byAuthor].map((book) => [book.book_id, book])).values()];
}

export async function fetchCategoryBooks(id) {
  try {
    const response = await fetch(`${API_URL}/books/categories/${id}`);
    if (!response.ok) {
      throw new Error("Failed to fetch categories");
    }
    const data = await response.json();
    return data;
  } catch (error) {
    console.error("FETCH ERROR:", error);
  }
}

// CATEGORIES ******************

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

// BOOKSHELF *************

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

// Currently reading

export async function fetchCurrentlyReading(userId, bookId) {
  try {
    const response = await fetch(`${API_URL}/users/${userId}/currently-reading/${bookId}`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
      },
    });
    const bookTitle = await response.json();
    if (!response.ok) {
      throw new Error("Could not add book");
    }
    return bookTitle;
  } catch (error) {
    console.error("Error adding book:", error);
  }
}

export async function removeCurrentlyReading(userId) {
  try {
    const response = await fetch(`${API_URL}/users/${userId}/currently-reading/null`, {
      method: "PATCH",
    });
    return response.ok;
  } catch (error) {
    console.error("Error removing book:", error);
    return false;
  }
}

// Want to read (favorites)

export async function fetchWantToRead(userId, bookId) {
  const response = await fetch(`${API_URL}/users/${userId}/favorites/${bookId}`, {
    method: "PUT",
    headers: {
      "Content-Type": "application/json",
    },
  });
  const bookTitle = await response.json();
  if (!response.ok) {
    if (response.status === 403) {
      throw new Error("You can not add more than ten book");
    }
    throw new Error("Could not add book");
  }
  return bookTitle;
}

export async function removeWantToRead(userId, bookId) {
  try {
    const response = await fetch(`${API_URL}/users/${userId}/favorites/${bookId}`, {
      method: "DELETE",
    });
    if (!response.ok) {
      throw new Error(`Could not remove book from read (${response.status})`);
    }
    return true;
  } catch (error) {
    console.error("Error removing book:", error);
    return false;
  }
}

// Read (finished reading)

export async function fetchRead(userId, bookId) {
  const currentDate = new Date().toISOString().slice(0, 10);
  const data = { finish_date: currentDate };
  try {
    const response = await fetch(`${API_URL}/users/${userId}/read/${bookId}`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(data),
    });
    const bookTitle = await response.json();
    if (!response.ok) {
      throw new Error("Could not add book");
    }
    return bookTitle;
  } catch (error) {
    console.error("Error adding book:", error);
  }
}

export async function removeRead(userId, bookId) {
  try {
    const response = await fetch(`${API_URL}/users/${userId}/read/${bookId}`, {
      method: "DELETE",
    });
    if (!response.ok) {
      throw new Error(`Could not remove book from read (${response.status})`);
    }
    return true;
  } catch (error) {
    console.error("Error removing book:", error);
    return false;
  }
}

// REVIEW *****************

export async function createReview(userId, data) {
  try {
    const response = await fetch(`${API_URL}/users/${userId}/reviews`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(data),
    });
    const succes = await response.json();
    if (!response.ok) {
      throw new Error("Could not add review");
    }
    return succes;
  } catch (error) {
    console.error("Error adding review:", error);
  }
}

export async function deleteReview(userId, reviewId) {
  try {
    const response = await fetch(`${API_URL}/users/${userId}/reviews/${reviewId}`, {
      method: "DELETE",
    });
    if (!response.ok) {
      throw new Error(`Could not delete review (${response.status})`);
    }
    return true;
  } catch (error) {
    console.error("Error deleting review:", error);
    return false;
  }
}
