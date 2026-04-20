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

- **NumPy** (`pip install numpy`, import: `import numpy as np`)
  Pacchetto fondamentale per il calcolo scientifico in Python. Base di quasi tutto l'ecosistema data science.
  Funzionalità principali:
  - Array N-dimensionali (`ndarray`): struttura dati centrale, molto più veloce delle liste Python
  - Broadcasting: operazioni element-wise tra array di forme diverse senza loop espliciti
  - Algebra lineare (`np.linalg`): prodotti matriciali, inversione, autovalori, SVD
  - Trasformate di Fourier (`np.fft`)
  - Generazione di numeri casuali (`np.random`)
  - Funzioni matematiche vettorizzate: `exp`, `log`, `sqrt`, `sin`, ecc.
  - Integrazione C/C++ e Fortran per estensioni custom
  Quando usarla: qualsiasi operazione numerica ad alte prestazioni; è la dipendenza di pandas, scipy, pytorch, ecc.
  Versione attuale: 2.4.4.

- **pandas** (`pip install pandas`, import: `import pandas as pd`)
  Libreria per manipolazione e analisi di dati tabulari e serie temporali, costruita su NumPy.
  Funzionalità principali:
  - `DataFrame` e `Series`: strutture dati etichettate con indexing flessibile
  - Gestione dati mancanti (`NaN`, `NA`, `NaT`)
  - Merge, join, groupby (split-apply-combine)
  - Reshaping e pivot di dataset
  - I/O: lettura/scrittura CSV, Excel, JSON, SQL, HDF5, Parquet
  - Serie temporali: date range, resampling, rolling/expanding window, shift/lag
  - Slicing e fancy indexing su etichette (`loc`, `iloc`)
  Quando usarla: praticamente sempre per caricare, pulire e trasformare dati prima di analisi o modelli.
  Versione attuale: 3.0.2.

- **SciPy** (`pip install scipy`, import: `import scipy`)
  Libreria di algoritmi scientifici di alto livello costruita su NumPy. Copre matematica, scienza e ingegneria.
  Funzionalità principali:
  - `scipy.stats`: distribuzioni statistiche, test di ipotesi (t-test, chi², KS, Shapiro-Wilk, ecc.)
  - `scipy.optimize`: minimizzazione, root finding, curve fitting (`curve_fit`)
  - `scipy.integrate`: integrazione numerica (quad, odeint, solve_ivp)
  - `scipy.linalg`: algebra lineare estesa (LU, QR, Cholesky, Schur)
  - `scipy.signal`: signal processing, filtri, FFT, convoluzione
  - `scipy.interpolate`: interpolazione 1D/2D (spline, griddata)
  - `scipy.sparse`: matrici sparse e solver associati
  Quando usarla: quando NumPy non basta — ottimizzazione, fitting, test statistici avanzati, ODE.
  Versione attuale: 1.17.1.

- **arch** (`pip install arch`, import: `from arch import arch_model`)
  Libreria di econometria finanziaria per modelli di volatilità condizionale (ARCH/GARCH) e test econometrici.
  Sviluppata da Kevin Sheppard (Oxford). Implementata con Cython/Numba per performance.
  Funzionalità principali:
  - Modelli di volatilità: ARCH, GARCH, TARCH, EGARCH, EWMA/RiskMetrics
  - Modelli della media: costante, AR, HAR (Heterogeneous Autoregression), con regressori esogeni
  - Distribuzioni degli errori: Normale, Student-t, Generalized Error Distribution
  - Unit root tests: ADF, DF-GLS, Phillips-Perron, KPSS, Zivot-Andrews, Variance Ratio
  - Cointegrazione: Engle-Granger, Phillips-Ouliaris, CCR, DOLS, FMOLS
  - Bootstrap per serie temporali: IID, Stationary, Circular Block, Moving Block
  - Multiple comparison: SPA, StepM, Model Confidence Set (MCS)
  - Long-run covariance: stimatori kernel (Bartlett/Newey-West) con bandwidth automatica
  Quando usarla: modellare e prevedere la volatilità di asset finanziari; test di stazionarietà e cointegrazione.
  Versione attuale: 8.0.0.

- **QuantEcon** (`pip install quantecon`, import: `import quantecon as qe`)
  Libreria open source di economia quantitativa sviluppata da Thomas Sargent e John Stachurski (Nobel/ANU).
  Copre i principali modelli e strumenti dell'economia dinamica computazionale.
  Funzionalità principali:
  - Catene di Markov discrete (`MarkovChain`): stazionarietà, ergodicità, simulazione, distribuzione stazionaria
  - Processi AR(1) e Markov discreti (`MarkovAsset`, `LAE`)
  - Dynamic programming: `DiscreteDP` per Bellman equation (policy/value iteration, modificato)
  - Modelli di crescita ottimale, RBC, Aiyagari, Lucas tree
  - Filtro di Kalman e stimatori per sistemi lineari-gaussiani
  - Processi stocastici: AR, MA, ARMA, VAR con simulazione e impulse response
  - Teoria dei giochi: Nash equilibria su giochi finiti
  Quando usarla: modelli macro/micro dinamici, ricerca economica, studio personale di economia quantitativa.
  Versione attuale: 0.11.2.

---

## Template per nuove voci

- **NomeLibreria** (`pip install nome`, import: `import nome`)
  Breve descrizione di cosa fa.
  Funzionalità principali:
  - ...
  Quando usarla / note personali: ...
