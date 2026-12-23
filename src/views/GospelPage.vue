<template>
  <div class="learning-page page-wrapper">
    <header class="learning-header">
      <p class="eyebrow">Uma introdução à Bíblia</p>
      <h1>O que é o Evangelho?</h1>
      <p>Evangelho significa boa notícia. Os primeiros cristãos anunciavam a morte e a ressurreição de Jesus Cristo como parte central dessa notícia. Você pode começar aqui, mesmo sem conhecer a Bíblia.</p>
      <router-link to="/estudos/o-convite-de-jesus" class="btn-primary">Continuar com o convite de Jesus</router-link>
    </header>
    <section v-for="(section, index) in sections" :key="section.title" class="learning-panel" :aria-labelledby="'gospel-' + index">
      <h2 :id="'gospel-' + index">{{ index + 1 }}. {{ section.title }}</h2>
      <p>{{ section.text }}</p>
      <p><strong>Leia na Bíblia</strong></p>
      <ul>
        <li v-for="reference in section.references" :key="reference">
          <a :href="passageUrl(reference)" target="_blank" rel="noopener noreferrer" class="learning-link">{{ reference }} (ARC, site externo, nova aba)</a>
        </li>
      </ul>
      <p><strong>Para conversar</strong> · {{ section.question }}</p>
    </section>
    <aside class="learning-note">
      <h2>Como continuar?</h2>
      <p>Leia as passagens no seu contexto e leve suas perguntas a alguém de uma comunidade cristã de confiança. Você pode seguir no seu ritmo.</p>
      <router-link to="/estudos/o-convite-de-jesus" class="btn-primary">Ler o convite de Jesus</router-link>
      <router-link to="/caminhada" class="learning-link"> Ver a caminhada em quatro encontros</router-link>
    </aside>
    <p class="study-meta">Este texto é um guia de apoio. Confira as referências na sua Bíblia ou nos links indicados.</p>
  </div>
</template>

<script setup>
const sections = [
  {
    title: 'Quem é Jesus?',
    text: 'João apresenta Jesus como a Palavra que estava com Deus e se fez humana. Ao conhecê-lo, podemos conhecer o Pai. A vida e os ensinamentos de Jesus convidam a reconhecer quem ele é e a segui-lo.',
    references: ['João 1:1–18'],
    question: 'O que João diz sobre Jesus e sua relação com o Pai?'
  },
  {
    title: 'O amor de Deus e o pecado',
    text: 'A Bíblia descreve o amor de Deus e também afirma que todos pecaram. Pecado envolve a desobediência a Deus e afeta nossa relação com ele e com outras pessoas. A iniciativa de Deus em Cristo anuncia esperança a pessoas que precisam de perdão.',
    references: ['João 3:16–17', 'Romanos 3:21–26'],
    question: 'Como essas passagens apresentam a necessidade humana e a iniciativa de Deus?'
  },
  {
    title: 'A cruz e a ressurreição',
    text: 'Paulo resume o Evangelho dizendo que Cristo morreu pelos nossos pecados, foi sepultado e ressuscitou. A ressurreição é central à esperança cristã. Leia também o restante de 1 Coríntios 15 para observar como Paulo explica sua importância.',
    references: ['1 Coríntios 15:1–4', 'Lucas 24:1–12'],
    question: 'Por que a ressurreição é importante para a mensagem anunciada por Paulo?'
  },
  {
    title: 'Graça, fé e arrependimento',
    text: 'Efésios relaciona a salvação à graça de Deus mediante a fé e apresenta as boas obras como parte da vida em Cristo. Jesus chama as pessoas ao arrependimento e à fé. Arrepender-se envolve voltar-se para Deus, e crer envolve confiar na boa notícia de Jesus.',
    references: ['Efésios 2:1–10', 'Marcos 1:14–15'],
    question: 'Como a graça e a fé se relacionam com a maneira de viver?'
  },
  {
    title: 'Começar a caminhar com Jesus',
    text: 'Seguir Jesus envolve aprender seus ensinamentos, orar e crescer no amor a Deus e ao próximo. A caminhada cristã acontece também em comunidade, com leitura das Escrituras e cuidado mútuo.',
    references: ['Mateus 6:5–15', 'João 15:1–12', 'Atos 2:42–47'],
    question: 'Que pergunta você gostaria de levar a uma próxima leitura com outras pessoas?'
  }
]

function passageUrl(reference) {
  return `https://www.biblegateway.com/passage/?search=${encodeURIComponent(reference)}&version=ARC`
}
</script>
