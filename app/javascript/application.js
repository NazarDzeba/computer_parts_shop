import "@hotwired/turbo-rails"
import "controllers"

// Flash messages auto-hide
document.addEventListener('turbo:load', () => {
  const flashMessages = document.querySelectorAll('.flash-message');
  
  flashMessages.forEach((message) => {
    setTimeout(() => {
      message.style.transition = 'opacity 0.5s, transform 0.5s';
      message.style.opacity = '0';
      message.style.transform = 'translateX(400px)';
      
      setTimeout(() => {
        message.remove();
      }, 500);
    }, 5000);
  });

  // Close button for flash messages
  document.querySelectorAll('.close-flash').forEach((btn) => {
    btn.addEventListener('click', (e) => {
      const message = e.target.closest('.flash-message');
      message.style.transition = 'opacity 0.3s, transform 0.3s';
      message.style.opacity = '0';
      message.style.transform = 'translateX(400px)';
      
      setTimeout(() => {
        message.remove();
      }, 300);
    });
  });
});

// Quantity buttons for cart
document.addEventListener('turbo:load', () => {
  document.querySelectorAll('.qty-btn').forEach((btn) => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      const form = e.target.closest('.quantity-form');
      const input = form.querySelector('.qty-input');
      const action = e.target.dataset.action;
      let currentValue = parseInt(input.value) || 1;
      const max = parseInt(input.max) || 999;

      if (action === 'increase' && currentValue < max) {
        input.value = currentValue + 1;
      } else if (action === 'decrease' && currentValue > 1) {
        input.value = currentValue - 1;
      }

      // Auto-submit form after change
      form.querySelector('.btn-update-qty').click();
    });
  });
});

// Image gallery for product page
document.addEventListener('turbo:load', () => {
  const thumbnails = document.querySelectorAll('.thumbnail');
  const mainImage = document.querySelector('.product-main-image');

  thumbnails.forEach((thumbnail) => {
    thumbnail.addEventListener('click', (e) => {
      e.preventDefault();
      if (mainImage) {
        mainImage.src = thumbnail.src;
        
        // Remove active class from all thumbnails
        thumbnails.forEach((t) => t.classList.remove('active'));
        // Add active class to clicked thumbnail
        thumbnail.classList.add('active');
      }
    });
  });

  // Add active class to first thumbnail
  if (thumbnails.length > 0) {
    thumbnails[0].classList.add('active');
  }
});

// User dropdown menu
document.addEventListener('turbo:load', () => {
  const userMenu = document.querySelector('.user-menu');
  
  if (userMenu) {
    userMenu.addEventListener('click', (e) => {
      const dropdown = userMenu.querySelector('.user-dropdown');
      if (dropdown) {
        dropdown.classList.toggle('show');
      }
    });

    // Close dropdown when clicking outside
    document.addEventListener('click', (e) => {
      if (!userMenu.contains(e.target)) {
        const dropdown = userMenu.querySelector('.user-dropdown');
        if (dropdown) {
          dropdown.classList.remove('show');
        }
      }
    });
  }
});

// Form validation
document.addEventListener('turbo:load', () => {
  const forms = document.querySelectorAll('form[data-validate="true"]');
  
  forms.forEach((form) => {
    form.addEventListener('submit', (e) => {
      const requiredFields = form.querySelectorAll('[required]');
      let isValid = true;

      requiredFields.forEach((field) => {
        if (!field.value.trim()) {
          isValid = false;
          field.classList.add('is-invalid');
        } else {
          field.classList.remove('is-invalid');
        }
      });

      if (!isValid) {
        e.preventDefault();
        alert('Будь ласка, заповніть всі обов\'язкові поля');
      }
    });
  });
});

// Delivery cost calculator
document.addEventListener('turbo:load', () => {
  const deliveryMethods = document.querySelectorAll('input[name="order[delivery_method]"]');
  const deliveryCostElement = document.querySelector('.delivery-cost');
  const totalAmountElement = document.querySelector('.total-amount');

  if (deliveryMethods.length > 0 && deliveryCostElement) {
    const subtotal = parseFloat(deliveryCostElement.dataset.subtotal) || 0;

    deliveryMethods.forEach((method) => {
      method.addEventListener('change', (e) => {
        let cost = 0;
        
        switch(e.target.value) {
          case 'courier':
            cost = 100;
            break;
          case 'post_office':
            cost = 80;
            break;
          case 'pickup_point':
            cost = 0;
            break;
        }

        deliveryCostElement.textContent = cost + ' ₴';
        
        if (totalAmountElement) {
          const total = subtotal + cost;
          totalAmountElement.textContent = total.toLocaleString('uk-UA') + ' ₴';
        }

        // Update hidden field
        const shippingCostField = document.querySelector('input[name="order[shipping_cost]"]');
        if (shippingCostField) {
          shippingCostField.value = cost;
        }
      });
    });
  }
});

console.log('Application JavaScript loaded');