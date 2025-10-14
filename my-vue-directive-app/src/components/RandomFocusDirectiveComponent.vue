<template>
  <div class="container">
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This input should be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input is not focused by the directive" />
  </div>
</template>

<script setup>
// Define the custom directive 'v-focus' inside the component
const vFocus = {
  mounted: (el) => {
    el.focus();
  }
}
</script>

<style scoped>
.container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100vh;
}
input {
  padding: 8px;
  margin: 4px;
}
</style>

</file>