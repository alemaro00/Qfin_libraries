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
  Mai usata; da provare per backtest di portafogli su dati storici (es. con yfinance).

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

---


