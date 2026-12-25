# Vaka Çalışması 2: Gürültü Engelleme Algoritmalarının Ses Kalitesi Analizi
# Amaç: Test odası ve müzik türü gibi çevresel faktörlerin etkisini kontrol ederek 5 algoritmayı karşılaştırmak.
# Model: y_ijl = mu + beta_i + alpha_j + gamma_l + epsilon_ijl

# 1. 5x5 Latin Kare Veri Setinin Oluşturulması
row <- factor(rep(1:5, each = 5))   # Müzik Türleri
col <- factor(rep(1:5, times = 5))  # Test Odaları
latin <- c("A","B","C","D","E",
           "B","C","D","E","A",
           "C","D","E","A","B",
           "D","E","A","B","C",
           "E","A","B","C","D")

y <- c(82,78,85,80,88,
       79,84,83,87,81,
       85,89,90,84,86,
       88,86,82,85,87,
       90,91,86,88,92)

data <- data.frame(row, col, latin, y)

# 2. Normallik Varsayımı Kontrolü (Shapiro-Wilk)
by(data$y, data$latin, shapiro.test)

# 3. Latin Kare ANOVA Modeli (alpha = 0.05)
latin_kare <- aov(y ~ row + col + latin, data = data)
summary(latin_kare)

# 4. Faktör Toplamları
tapply(data$y, data$latin, sum)
tapply(data$y, data$row, sum)
tapply(data$y, data$col, sum)

# 5. İkili Karşılaştırmalar (Tukey HSD)
TukeyHSD(latin_kare)

# 6. Görselleştirme
boxplot(y ~ row,
        data = data,
        col = c("lightblue", "lightgreen", "lightcoral", "lightyellow", "lightsteelblue"),
        main = "Müzik Türlerine Göre Dağılım",
        xlab = "Müzik Türleri",
        ylab = "Ses Kalite Skoru")

boxplot(y ~ latin,
        data = data,
        col = c("lightblue", "lightgreen", "lightcoral", "lightyellow", "lightsteelblue"),
        main = "Algoritmalara Göre Dağılım",
        xlab = "Algoritmalar",
        ylab = "Ses Kalite Skoru")

# İş Kararı:
# Algoritmalar arasında anlamlı fark bulunmuştur (p = 0.0307).
# Tukey testine göre E algoritması B algoritmasından anlamlı derecede daha yüksek skor üretmektedir (p = 0.026).
