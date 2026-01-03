<script setup>
import { onMounted, ref } from "vue";

const apiBase = import.meta.env.VITE_API_BASE || "http://localhost:8080";
const health = ref(null);
const accounts = ref([]);
const err = ref("");

onMounted(async () => {
  try {
    const h = await fetch(`${apiBase}/api/health`).then(r => r.json());
    health.value = h;

    const a = await fetch(`${apiBase}/api/accounts`).then(r => r.json());
    accounts.value = a;
  } catch (e) {
    err.value = String(e);
  }
});
</script>

<template>
  <div style="font-family: sans-serif; padding: 16px;">
    <h1>Billing Tool</h1>

    <div v-if="err" style="color: red;">{{ err }}</div>

    <h2>API Health</h2>
    <pre>{{ health }}</pre>

    <h2>Accounts</h2>
    <ul>
      <li v-for="a in accounts" :key="a.id">{{ a.name }} (id={{ a.id }})</li>
    </ul>

    <p style="opacity: 0.7;">次は payments 一覧と口座別集計を載せる。</p>
  </div>
</template>
