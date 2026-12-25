# Vaka Çalışması 1: Dijital Yayın Platformu Arayüz ve Öneri Algoritması Optimizasyonu
# Amaç: 3 farklı öneri algoritması ve 2 farklı arayüz tasarımının kullanıcı izleme süresine etkisini incelemek.
# Model: y_ijl = mu + alpha_i + beta_j + (alpha*beta)_ij + epsilon_l(ij)

# 1. Veri Setinin Oluşturulması
arayuz <- factor(rep(c("klasik", "modern"), each = 9))
algoritma <- factor(rep(c("algoritma1", "algoritma2", "algoritma3"), each = 3, times = 2))
performans <- c(
  120, 118, 122,
  128, 130, 127,
  125, 124, 126,
  135, 138, 140,
  150, 152, 149,
  145, 147, 146
)

veri <- data.frame(arayuz, algoritma, performans)

# 2. Özet İstatistikler
aggregate(performans ~ arayuz + algoritma, veri, sum)
tapply(veri$performans, veri$algoritma, sum)
tapply(veri$performans, veri$arayuz, sum)

# 3. İki Yönlü ANOVA Modeli (alpha = 0.05)
modelfaktor <- aov(performans ~ arayuz * algoritma, data = veri)
summary(modelfaktor)

# 4. Etkileşim Grafiği
interaction.plot(
  veri$algoritma,
  veri$arayuz,
  veri$performans,
  xlab = "Algoritma",
  ylab = "Ortalama İzleme Süresi",
  trace.label = "Arayüz"
)

# 5. Dağılım Grafikleri
boxplot(performans ~ algoritma,
        data = veri,
        col = c("lightpink", "lightgreen", "lightblue"),
        main = "Algoritmaya Göre Dağılım",
        xlab = "Algoritmalar",
        ylab = "Kullanıcı İzleme Süresi")

boxplot(performans ~ arayuz,
        data = veri,
        col = c("lightblue", "lightpink"),
        main = "Arayüze Göre Dağılım",
        xlab = "Arayüzler",
        ylab = "Kullanıcı İzleme Süresi")

# İş Kararı:
# Arayüz (p < 0.001) ve algoritma (p < 0.001) ana etkileri anlamlıdır; etkileşim anlamlı değildir (p = 0.106).
# En yüksek izleme süresi için Modern Arayüz + Algoritma 2 kombinasyonuna geçiş önerilir.
