<template>
  <div class="learning-page page-wrapper">
    <header class="learning-header">
      <p class="eyebrow">Uma introdução à Bíblia</p>
      <h1>O que é o Evangelho?</h1>
      <p>Evangelho significa boa notícia. É a notícia do que Deus fez por meio de Jesus: sua vida, sua morte pelos nossos pecados e sua ressurreição. Essa notícia chama as pessoas a se arrependerem, crerem em Jesus e aprenderem a segui-lo.</p>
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
    text: 'João apresenta Jesus como a Palavra eterna: ele estava com Deus, era Deus e se fez humano. Jesus revela o Pai; por isso, conhecer o que João testemunha sobre ele é essencial para compreender a mensagem cristã.',
    references: ['João 1:1–18'],
    question: 'O que João diz sobre Jesus, sua relação com o Pai e sua vinda ao mundo?'
  },
  {
    title: 'O amor de Deus e o pecado',
    text: 'A Bíblia afirma que todos pecaram e precisam da graça de Deus. Pecado não é apenas cometer erros isolados: é a realidade de nossa rebeldia contra Deus, que também prejudica nossas relações. Em Cristo, Deus oferece gratuitamente a justificação — sermos declarados justos diante dele — por meio da redenção. Essa dádiva não é conquista humana.',
    references: ['João 3:16–17', 'Romanos 3:21–26'],
    question: 'Como essas passagens apresentam a necessidade humana e a iniciativa graciosa de Deus?'
  },
  {
    title: 'A cruz e a ressurreição',
    text: 'Paulo resume o Evangelho dizendo que Cristo morreu pelos nossos pecados, foi sepultado e ressuscitou. A cruz não é apenas um exemplo de amor: ela está no centro da obra de Deus para nos reconciliar consigo. A ressurreição anuncia que Jesus venceu a morte e fundamenta a esperança cristã.',
    references: ['1 Coríntios 15:1–4', 'Lucas 24:1–12'],
    question: 'O que a morte e a ressurreição de Jesus significam para a boa notícia anunciada pelos primeiros cristãos?'
  },
  {
    title: 'Graça, fé e arrependimento',
    text: 'Efésios ensina que a salvação é pela graça, mediante a fé, e não o resultado de obras que possamos apresentar como mérito. As boas obras vêm depois: fazem parte da nova vida que Deus concede em Cristo. Jesus chama as pessoas ao arrependimento — voltar-se para Deus — e à fé, que é confiar na boa notícia e nele.',
    references: ['Efésios 2:1–10', 'Marcos 1:14–15'],
    question: 'Por que as boas obras não são o preço da salvação, e como a graça transforma a maneira de viver?'
  },
  {
    title: 'Começar a caminhar com Jesus',
    text: 'Seguir Jesus é uma caminhada de confiança, aprendizado e obediência, sustentada pela graça — não uma tentativa de comprar a aceitação de Deus pelo próprio desempenho. Os primeiros cristãos perseveravam no ensino dos apóstolos, na comunhão, no partir do pão e nas orações. A fé cristã é vivida também junto de uma comunidade.',
    references: ['Mateus 6:5–15', 'João 15:1–12', 'Atos 2:42–47'],
    question: 'Que práticas da comunidade cristã em Atos 2 podem ajudar vocês a caminhar juntos com Jesus?'
  }
]

function passageUrl(reference) {
  return `https://www.biblegateway.com/passage/?search=${encodeURIComponent(reference)}&version=ARC`
}
</script>
