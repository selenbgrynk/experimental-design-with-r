# Experimental Design & Multivariate Analysis with R

Bu depo, ürün geliştirme ve kullanıcı deneyimi süreçlerinde istatistiksel deney tasarımı (Design of Experiments) yöntemlerinin R ile nasıl uygulandığını gösteren 3 farklı vaka çalışmasını içermektedir.

## Projede Yer Alan Vakalar

| Vaka | İş Problemi | Deney Tasarımı | Kullanılan Yöntemler | Temel Sonuç |
| :--- | :--- | :--- | :--- | :--- |
| **Vaka 1** | Dijital yayın platformunda arayüz ve öneri algoritmasının izleme süresine etkisi | 2x3 Faktöriyel Tasarım | ANOVA, Etkileşim Grafiği, Kutu Grafiği | Modern Arayüz + Algoritma 2 en yüksek performansı sağlar (Etkileşim anlamsız, $p = 0.106$). |
| **Vaka 2** | Gürültü engelleme algoritmalarının ses kalitesine etkisi (oda ve müzik türü kontrol edilerek) | 5x5 Latin Kare Tasarımı | Shapiro-Wilk, ANOVA, Tukey HSD | Algoritma E, B'ye kıyasla anlamlı derecede daha yüksek ses kalitesi sunar ($p = 0.026$). |
| **Vaka 3** | VR oyununda grafik ve fizik motorlarının kullanıcı deneyimine etkisi | 4x4 Greko-Latin Kare Tasarımı | ANOVA, Kutu Grafiği | Motorlar ve test koşulları arasında anlamlı bir fark yoktur ($p > 0.05$). |

## Kullanılan Araçlar
- **Dil:** R
- **Yöntemler:** Varyans Analizi (ANOVA), Çoklu Karşılaştırma Testi (Tukey HSD), Normallik Testi (Shapiro-Wilk)
