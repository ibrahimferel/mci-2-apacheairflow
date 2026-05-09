# Katalog query untuk eksplorasi visualisasi di Metabase.
# Tabel sumber: analytics.wikipedia_trending (Top 30 artikel paling sibuk).
# Tiap query disusun sederhana — tanpa kalkulasi di SELECT, tanpa CASE/AS/subquery/filter.
# Salin satu per satu ke SQL Editor.


# =========================================================
# NUMBER CARD — KPI tunggal
# =========================================================

# Q1 — total artikel yang dipantau
SELECT COUNT(*) FROM analytics.wikipedia_trending;


# Q2 — total seluruh suntingan
SELECT SUM(total_edits) FROM analytics.wikipedia_trending;


# Q3 — total seluruh bot edits
SELECT SUM(bot_edits) FROM analytics.wikipedia_trending;


# Q4 — total bytes berubah
SELECT SUM(total_bytes_changed) FROM analytics.wikipedia_trending;


# Q5 — rata-rata suntingan per artikel
SELECT AVG(total_edits) FROM analytics.wikipedia_trending;


# Q6 — rata-rata bot edits per artikel
SELECT AVG(bot_edits) FROM analytics.wikipedia_trending;


# Q7 — rata-rata bytes berubah per artikel
SELECT AVG(total_bytes_changed) FROM analytics.wikipedia_trending;


# =========================================================
# BAR CHART (vertikal) — perbandingan top N
# =========================================================

# Q8 — top 10 paling banyak disunting
SELECT title, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC
LIMIT 10;


# Q9 — top 10 paling banyak diubah bytes-nya
SELECT title, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_bytes_changed DESC
LIMIT 10;


# Q10 — top 10 paling sering disentuh bot
SELECT title, bot_edits
FROM analytics.wikipedia_trending
ORDER BY bot_edits DESC
LIMIT 10;


# =========================================================
# HORIZONTAL BAR CHART — lebih banyak label, baca dari samping
# =========================================================

# Q11 — top 15 by edits
SELECT title, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC
LIMIT 15;


# Q12 — top 15 by bytes
SELECT title, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_bytes_changed DESC
LIMIT 15;


# =========================================================
# STACKED BAR CHART — dua measure dengan skala sama
# =========================================================

# Q13 — bot edits + total_edits per artikel
SELECT title, bot_edits, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC
LIMIT 10;


# =========================================================
# SCATTER PLOT — relasi antar dua measure
# =========================================================

# Q14 — edits vs bytes
SELECT title, total_edits, total_bytes_changed
FROM analytics.wikipedia_trending;


# Q15 — edits vs bot
SELECT title, total_edits, bot_edits
FROM analytics.wikipedia_trending;


# Q16 — bot vs bytes
SELECT title, bot_edits, total_bytes_changed
FROM analytics.wikipedia_trending;


# =========================================================
# BUBBLE CHART — tiga dimensi: X, Y, ukuran bubble
# =========================================================

# Q17 — total_edits (X), total_bytes_changed (Y), bot_edits (size)
SELECT title, total_edits, total_bytes_changed, bot_edits
FROM analytics.wikipedia_trending;


# =========================================================
# LINE CHART — pola/tren saat di-sort
# =========================================================

# Q18 — line chart total_edits (urut DESC)
SELECT title, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC;


# Q19 — line chart bot_edits (urut DESC)
SELECT title, bot_edits
FROM analytics.wikipedia_trending
ORDER BY bot_edits DESC;


# Q20 — line chart bytes berubah (urut DESC)
SELECT title, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_bytes_changed DESC;


# =========================================================
# AREA CHART — line chart yang area di bawahnya diisi warna
# =========================================================

# Q21 — area chart edits
SELECT title, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC;


# =========================================================
# PIE / DONUT CHART — proporsi
# =========================================================

# Q22 — proporsi artikel per nilai bot_edits
SELECT bot_edits, COUNT(*)
FROM analytics.wikipedia_trending
GROUP BY bot_edits;


# Q23 — proporsi semua artikel by total_edits (slice = title)
SELECT title, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC;


# Q24 — proporsi semua artikel by bytes berubah
SELECT title, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_bytes_changed DESC;


# =========================================================
# TREEMAP — kotak proporsional
# =========================================================

# Q25 — treemap proporsi suntingan per artikel
SELECT title, total_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC;


# Q26 — treemap proporsi bytes berubah per artikel
SELECT title, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_bytes_changed DESC;


# Q27 — treemap proporsi bot edits per artikel
SELECT title, bot_edits
FROM analytics.wikipedia_trending
ORDER BY bot_edits DESC;


# =========================================================
# COMBO CHART — bar + line dalam satu grafik
# =========================================================

# Q28 — total_edits + bot_edits per artikel (top 15)
SELECT title, total_edits, bot_edits
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC
LIMIT 15;


# =========================================================
# PIVOT TABLE — distribusi via GROUP BY
# =========================================================

# Q29 — distribusi: berapa artikel per nilai bot_edits
SELECT bot_edits, COUNT(*)
FROM analytics.wikipedia_trending
GROUP BY bot_edits
ORDER BY bot_edits;


# Q30 — distribusi: berapa artikel per nilai total_edits
SELECT total_edits, COUNT(*)
FROM analytics.wikipedia_trending
GROUP BY total_edits
ORDER BY total_edits;


# =========================================================
# TABLE — tampilan tabular
# =========================================================

# Q31 — tabel semua kolom, urut total_edits
SELECT title, total_edits, bot_edits, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_edits DESC;


# Q32 — tabel diurut bot_edits
SELECT title, total_edits, bot_edits, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY bot_edits DESC;


# Q33 — tabel diurut bytes berubah
SELECT title, total_edits, bot_edits, total_bytes_changed
FROM analytics.wikipedia_trending
ORDER BY total_bytes_changed DESC;