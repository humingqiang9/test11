<template>
  <div class="login-container">
    <form @submit.prevent="onSubmit" class="login-form">
      <h2>Вход</h2>
      <div class="form-group">
        <label for="username">Имя пользователя:</label>
        <input
          type="text"
          id="username"
          v-model="username"
          required
          :class="{ 'error': v$.username.$error }"
        />
        <span v-if="v$.username.$error" class="error-message">
          {{ v$.username.$error }}
        </span>
      </div>
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input
          type="password"
          id="password"
          v-model="password"
          required
          :class="{ 'error': v$.password.$error }"
        />
        <span v-if="v$.password.$error" class="error-message">
          {{ v$.password.$error }}
        </span>
      </div>
      <button type="submit" :disabled="v$.$invalid">Войти</button>
      <div v-if="error" class="error-message">{{ error }}</div>
    </form>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useVuelidate } from '@vuelidate/core';
import { required, minLength } from '@vuelidate/validators';

// Состояние формы
const username = ref('');
const password = ref('');
const error = ref('');

// Правила валидации
const rules = {
  username: { required },
  password: { required, minLength: minLength(6) }
};

const v$ = useVuelidate(rules, { username, password });

// Обработчик отправки формы
const onSubmit = async () => {
  // Сброс предыдущей ошибки
  error.value = '';

  // Проверка валидности
  const isValid = await v$.value.$validate();
  if (!isValid) return;

  // Здесь будет логика аутентификации
  console.log('Отправка данных:', { username: username.value, password: password.value });

  // Имитация ошибки аутентификации
  if (username.value !== 'admin' || password.value !== 'password') {
    error.value = 'Неверное имя пользователя или пароль.';
    return;
  }

  alert('Успешный вход!');
};
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f0f2f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 0.5rem;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

input.error {
  border-color: red;
}

.error-message {
  color: red;
  font-size: 0.875rem;
  margin-top: 0.25rem;
  display: block;
}

button {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 1rem;
}

button:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}
</style>