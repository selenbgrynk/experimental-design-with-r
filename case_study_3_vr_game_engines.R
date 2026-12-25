# Vaka Çalışması 3: VR Oyunlarında Grafik ve Fizik Motoru Performans Analizi
# Amaç: Kullanıcı ve VR gözlük modeli etkisini bloklayarak 4 grafik ve 4 fizik motorunu karşılaştırmak.
# Model: Y_ijlm = mu + beta_i + alpha_j + gamma_l + Delta_m + epsilon_ijlm

# 1. 4x4 Greko-Latin Kare Veri Setinin Oluşturulması
row <- factor(rep(1:4, each = 4))   # Kullanıcılar
col <- factor(rep(1:4, times = 4))  # VR Gözlük Modelleri

latin <- factor(c(
  "A", "B", "C", "D",
  "B", "A", "D", "C",
  "C", "D", "A", "B",
  "D", "C", "B", "A"
)) # Grafik Motorları

greek <- factor(c(
  "alpha", "beta", "gamma", "delta",
  "gamma", "delta", "alpha", "beta",
  "delta", "gamma", "beta", "alpha",
  "beta", "alpha", "delta", "gamma"
)) # Fizik Motorları

y <- c(
  88,84,91,86,
  85,90,87,83,
  92,89,86,86,
  87,85,90,91
) # Kullanıcı Deneyim Puanı

greko_latin_kare <- data.frame(row, col, latin, greek, y)

# 2. Toplam ve Ortalama Özetleri
tapply(greko_latin_kare$y, greko_latin_kare$latin, mean)
tapply(greko_latin_kare$y, greko_latin_kare$greek, mean)
tapply(greko_latin_kare$y, greko_latin_kare$row, mean)
tapply(greko_latin_kare$y, greko_latin_kare$col, mean)

# 3. Greko-Latin Kare ANOVA Modeli (alpha = 0.05)
greko_latin_model <- aov(y ~ row + col + latin + greek, data = greko_latin_kare)
summary(greko_latin_model)

# 4. Görselleştirme
boxplot(y ~ latin,
        data = greko_latin_kare,
        col = c("lightblue", "lightgreen", "lightpink", "lightsalmon"),
        main = "Grafik Motorlarına Göre Dağılım",
        xlab = "Grafik Motorları",
        ylab = "Deneyim Puanı")

boxplot(y ~ greek,
        data = greko_latin_kare,
        col = c("lightblue", "lightgreen", "lightpink", "lightsalmon"),
        main = "Fizik Motorlarına Göre Dağılım",
        xlab = "Fizik Motorları",
        ylab = "Deneyim Puanı")

# İş Kararı:
# Hiçbir faktörde istatistiksel olarak anlamlı bir fark bulunmamıştır (p > 0.05).
# Motor seçiminde kullanıcı puanından ziyade lisans maliyeti veya geliştirme kolaylığı önceliklendirilebilir.
