# Archivio Librerie Python

Unico elenco personale delle librerie da ricordare.

## Librerie

- **PyPortfolioOpt** (`pip install pyportfolioopt`, import: `from pypfopt import EfficientFrontier`)
  Libreria per l'ottimizzazione finanziaria di portafogli azionari basata sulla teoria di Markowitz (1952).
  Calcola l'allocazione ottimale dei pesi tra asset minimizzando il rischio o massimizzando il Sharpe ratio.
  Funzionalità principali:
  - Efficient Frontier (frontiera efficiente mean-variance)
  - Stima dei rendimenti attesi (media storica, CAPM, exponential weighting)
  - Modelli di rischio/covarianza (sample covariance, shrinkage di Ledoit-Wolf, semicovarianza)
  - Black-Litterman: combina rendimenti impliciti di mercato con view personali
  - Hierarchical Risk Parity (HRP): clustering per trovare asset non correlati
  - Mean-CVaR e Mean-semivariance optimization
  - Allocazione discreta: converte pesi continui in numero intero di azioni acquistabili
  - Supporto nativo per DataFrame pandas

- **PyTorch** (`pip install torch`, import: `import torch`)
  Framework di deep learning sviluppato da Meta, standard de facto nella ricerca e produzione ML.
  Funzionalità principali:
  - Tensori GPU-accelerati (sostituto di NumPy con CUDA/ROCm/Intel GPU)
  - Autograd dinamico (tape-based): grafo computazionale costruito a runtime, facile da debuggare
  - `torch.nn`: moduli per costruire reti neurali (linear, conv, RNN, transformer, ecc.)
  - `torch.optim`: ottimizzatori (SGD, Adam, AdamW, ecc.)
  - `torch.utils.data`: DataLoader per pipeline di training
  - TorchScript (`torch.jit`): serializza e ottimizza modelli per deployment
  - Integrazione con torchvision, torchaudio, torchtext per domini specifici
  Usato per: classificazione, regressione, NLP, computer vision, RL, time-series forecasting.
  Versione attuale: 2.11.0 (aprile 2026).

- **hmmlearn** (`pip install hmmlearn`, import: `from hmmlearn import hmm`)
  Libreria per Hidden Markov Models (HMM): modelli in cui uno stato latente (nascosto) evolve secondo una catena di Markov e genera osservazioni visibili.
  API simile a scikit-learn (fit/predict/score).
  Funzionalità principali:
  - `GaussianHMM`: stati latenti con emissioni gaussiane (es. modellare regimi di mercato: bull/bear/sideways)
  - `GMMHMM`: emissioni come mixture of Gaussians
  - `MultinomialHMM`: emissioni discrete
  - Algoritmo di Viterbi per decodificare la sequenza di stati più probabile
  - Algoritmo Baum-Welch (EM) per apprendimento non supervisionato dei parametri
  Quando usarla: identificare regimi nascosti in serie storiche finanziarie, NLP sequenziale, analisi del DNA.
  Nota: libreria in manutenzione limitata; stabile ma non in sviluppo attivo. Versione: 0.3.3.

- **PyMC** (`pip install pymc`, import: `import pymc as pm`)
  Framework di programmazione probabilistica Bayesiana con MCMC avanzato.
  Usa PyTensor come backend computazionale (compilazione C/JAX).
  Funzionalità principali:
  - MCMC con No-U-Turn Sampler (NUTS): campionamento efficiente anche su spazi ad alta dimensione
  - Variational Inference (ADVI): approssimazione veloce della posteriore
  - Sintassi intuitiva: `x = pm.Normal("x", mu=0, sigma=1)` definisce direttamente la prior
  - Supporto per modelli gerarchici (pooling parziale tra gruppi)
  - Posterior predictive checks e diagnostica automatica (r-hat, ESS)
  - Integrazione con ArviZ per visualizzazione e analisi delle posteriors
  Quando usarla: inferenza Bayesiana, regressione con incertezza, modelli gerarchici, stima parametri con dati scarsi.
  Versione attuale: 5.28.4 (aprile 2026).

- **pandas-ta** (`pip install pandas-ta`, import: `import pandas_ta as ta`)
  Libreria completa di analisi tecnica per serie storiche finanziarie su DataFrame pandas.
  150+ indicatori implementati con numpy/numba per performance elevata.
  Funzionalità principali (momentum):
  - RSI (Relative Strength Index): misura la velocità e magnitudine dei movimenti di prezzo
  - MACD (Moving Average Convergence/Divergence): differenza tra EMA veloce e lenta + signal line
  - Stochastic Oscillator (%K, %D): posizione del prezzo nel range recente
  - ROC (Rate of Change): variazione percentuale rispetto a N periodi fa
  - MOM (Momentum): differenza assoluta tra prezzo attuale e N periodi fa
  - PPO (Percentage Price Oscillator): versione percentuale del MACD
  - CCI, Williams %R, TRIX, Ultimate Oscillator
  - 60 pattern candlestick (richiede TA-Lib installato separatamente)
  Uso: `df.ta.rsi(length=14)` oppure `df.ta.strategy("all")` per calcolare tutto.
  Versione attuale: 0.4.71b0.

---

## Template per nuove voci

- **NomeLibreria** (`pip install nome`, import: `import nome`)
  Breve descrizione di cosa fa.
  Funzionalità principali:
  - ...
  Quando usarla / note personali: ...
