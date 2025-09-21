# Análise de Desempenho Acadêmico de Alunos

Este projeto apresenta uma análise exploratória e de modelagem preditiva sobre um conjunto de dados acadêmicos de 200 alunos. O objetivo é identificar os principais fatores que influenciam o desempenho em exames e oferecer insights acionáveis.

---

### **Sumário**
1.  **Dados e Metodologia**
2.  **Análise Exploratória (SQL)**
3.  **Análise de Correlação e Regressão (Python)**
4.  **Principais Insights e Conclusões**
5.  **Recomendações e Próximos Passos**

---

### **1. Dados e Metodologia**

O conjunto de dados contém informações acadêmicas de 200 alunos, com as seguintes variáveis:
- `student_id`: ID único do aluno.
- `hours_studied`: Horas de estudo.
- `sleep_hours`: Horas de sono.
- `attendance_percent`: Porcentagem de frequência.
- `previous_scores`: Notas de avaliações anteriores.
- `exam_score`: Nota final do exame.

As ferramentas utilizadas para esta análise foram:
- **SQL**: Para a fase inicial de exploração de dados.
- **Python**: Utilizando as bibliotecas **Pandas**, **Scikit-learn** e **Matplotlib** para a modelagem e visualização.

---

### **2. Análise Exploratória (SQL)**

A primeira etapa da análise foi realizada usando SQL para obter uma visão geral dos dados.

**Estatísticas Descritivas:**
- **Média de `exam_score`:** 33.95
- **Média de `hours_studied`:** 6.32
- **Média de `previous_scores`:** 66.8

**Tendências Observadas:**
- A nota do `exam_score` aumenta consistentemente com as horas de estudo.
    - **Mais de 10h de estudo:** Média de 41.78
    - **5-10h de estudo:** Média de 35.62
    - **Menos de 5h de estudo:** Média de 28.5
- Alunos com melhor desempenho tendem a ter notas anteriores (`previous_scores`) elevadas e dedicam mais tempo aos estudos.

---

### **3. Análise de Correlação e Regressão (Python)**

Para quantificar a influência de cada fator, foram calculadas as correlações e um modelo de **Regressão Linear** foi construído.

**Resultados da Correlação:**
- `hours_studied` vs. `exam_score`: **0.78** (Forte correlação positiva)
- `sleep_hours` vs. `exam_score`: **0.19** (Correlação fraca)
- `attendance_percent` vs. `exam_score`: **0.23** (Correlação fraca)

**Modelo de Regressão Linear:**
- **Coeficiente de Determinação (R²):** 0.85
    - *Isso significa que 85% da variação na nota do exame é explicada pelas variáveis do nosso modelo.*
- **Erro Quadrático Médio (MSE):** 7.76
- **Coeficiente de `hours_studied`:** 1.55
    - *Para cada hora adicional de estudo, a nota do exame tende a aumentar em 1.55 pontos, mantendo as outras variáveis constantes.*

 ---

 ### **4. Principais Insights e Conclusões**

1.  **O Tempo de Estudo é o Fator Decisivo:** A análise e o modelo de regressão confirmam que a quantidade de horas dedicadas aos estudos é o principal preditor do desempenho em exames.

2.  **Discrepância de Desempenho:** Foi identificada uma queda preocupante e generalizada nas notas de `exam_score` em comparação com `previous_scores`. Nenhum aluno obteve uma nota no exame final superior à sua nota anterior, indicando uma possível desconexão entre o conteúdo das avaliações prévias e o exame final.

---

### **5. Recomendações e Próximos Passos**

Com base nos resultados, sugerimos as seguintes ações:
- **Incentivar o Aumento de Horas de Estudo:** Implementar programas de tutoria ou workshops de técnicas de estudo.
- **Investigar a Discrepância das Notas:** Analisar o conteúdo e o formato do exame final para identificar a causa da queda de desempenho.
- **Coletar Mais Dados:** Coletar dados sobre o tipo de preparação para o exame (revisão de grupo, exercícios, etc.) para uma análise mais detalhada.
