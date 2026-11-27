# Singapore REITs: 10-Year SQL Analysis

A SQL analysis of 10 years of monthly data on Singapore REITs (S-REITs), ranking them on share price growth, stability, dividend yield and valuation (EV/EBITDA, P/B, P/E). Built for the Quantic MSBA.

**Tools:** SQL (PostgreSQL), Excel

## Files

| File | What it is |
|---|---|
| [`SREIT_MSBA_Project.sql`](SREIT_MSBA_Project.sql) | Table setup and all 10 queries |
| [`singapore-reits-10y-clean-data.xlsx`](singapore-reits-10y-clean-data.xlsx) | The cleaned 10-year dataset |

The data sits in two tables: `reit_info` (ticker, name, sector, sponsor) and `monthly_metrics` (monthly share price, dividend yield, EV/EBITDA, P/B and P/E per REIT).

## Questions and findings

For each "most stable" question, we used the standard deviation over the last 10 years. For the others, we used 10-year averages.

### Growth and stability

| # | Question | Top 3 |
|---|---|---|
| 1 | Highest average YoY share price growth | CapitaLand Ascendas REIT (7%), Mapletree Industrial Trust (4%), Frasers Centrepoint Trust (3%) |
| 2 | Most stable share price | CapitaLand Ascott Trust (13%), Keppel REIT (14%), CapitaLand Integrated Commercial Trust (15%) |

The top growers point to investor confidence in long-term capital appreciation. The most stable names suggest a predictable portfolio.

### Income

| # | Question | Top 3 |
|---|---|---|
| 3 | Highest average dividend yield | CapitaLand Ascendas REIT (6.2%), Mapletree Industrial Trust (5.8%), Suntec REIT (5.7%) |
| 4 | Most stable dividend yield | CapitaLand Ascendas REIT (2.5%), Suntec REIT (6.7%), Frasers Centrepoint Trust (8.7%) |

High, steady yields indicate consistent cash flow and income that holds up in downturns.

### Valuation

| # | Question | Top 3 |
|---|---|---|
| 5 | Most undervalued on EV/EBITDA | CapitaLand Ascendas REIT (20x), Mapletree Industrial Trust (20x), CapitaLand Integrated Commercial Trust (23x) |
| 6 | Most stable EV/EBITDA | CapitaLand Ascendas REIT (0.9x), Frasers Centrepoint Trust (2.7x), Mapletree Industrial Trust (2.8x) |
| 7 | Most undervalued on P/B | Suntec REIT (0.7x), Keppel REIT (0.8x), CapitaLand Ascott Trust (0.9x) |
| 8 | Most consistently undervalued on P/B | CapitaLand Ascendas REIT (0.06x), Frasers Centrepoint Trust (0.09x), Keppel REIT (0.09x) |
| 9 | Most undervalued on P/E | CapitaLand Ascendas REIT (27x), Mapletree Industrial Trust (28x), CapitaLand Integrated Commercial Trust (30x) |
| 10 | Most consistently undervalued on P/E | CapitaLand Ascendas REIT (2x), Frasers Centrepoint Trust (3x), Mapletree Industrial Trust (4x) |

A P/B below 1x means the market prices these REITs below their book value. Low, stable multiples point to reliable asset valuations and a predictable earnings profile.

**CapitaLand Ascendas REIT appears in 8 of the 10 rankings.**

---

More projects: [github.com/andrizomai](https://github.com/andrizomai)
