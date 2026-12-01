document.addEventListener("DOMContentLoaded", function () {
    const searchInput = document.getElementById("restaurantSearch");
    const cards = document.querySelectorAll(".restaurant-card");
    const dishButtons = document.querySelectorAll(".dish-circle-card");
    const clearBtn = document.getElementById("clearDishFilter");

    function filterCards(query) {
        const q = query.trim().toLowerCase();
        cards.forEach(function (card) {
            const name = (card.dataset.name || "").toLowerCase();
            const cuisine = (card.dataset.cuisine || "").toLowerCase();
            const address = (card.dataset.address || "").toLowerCase();
            const match = !q || name.includes(q) || cuisine.includes(q) || address.includes(q);
            card.style.display = match ? "flex" : "none";
        });
    }

    if (searchInput) {
        searchInput.addEventListener("input", function () {
            dishButtons.forEach((b) => b.classList.remove("active"));
            if (clearBtn) clearBtn.style.display = "none";
        });
    }

    dishButtons.forEach(function (btn) {
        btn.addEventListener("click", function () {
            const filter = btn.dataset.filter || "";
            dishButtons.forEach((b) => b.classList.remove("active"));
            btn.classList.add("active");
            if (clearBtn) clearBtn.style.display = "inline-block";
            if (searchInput) searchInput.value = "";
            filterCards(filter);
        });
    });

    if (clearBtn) {
        clearBtn.addEventListener("click", function () {
            dishButtons.forEach((b) => b.classList.remove("active"));
            clearBtn.style.display = "none";
            if (searchInput) searchInput.value = "";
            filterCards("");
        });
    }
});
