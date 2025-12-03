data2008<-read.table(file=file.choose(),header=TRUE)
data2008
data2009<-read.table(file=file.choose(),header=TRUE)
data2009
data2010<-read.table(file=file.choose(),header=TRUE)
data2010
data2011<-read.table(file=file.choose(),header=TRUE)
data2011
data2012<-read.table(file=file.choose(),header=TRUE)
data2012
data2013<-read.table(file=file.choose(),header=TRUE)
data2013
data2014<-read.table(file=file.choose(),header=TRUE)
data2014
data2015<-read.table(file=file.choose(),header=TRUE)
# Charger les packages nécessaires

library(dplyr)

data2015 <- data2015 %>%
  mutate(
    SEANCE = as.character(SEANCE),
    SEANCE = case_when(
      nchar(SEANCE) == 7 ~ paste0("0", SEANCE),
      nchar(SEANCE) == 8 ~ SEANCE,
      TRUE ~ NA_character_
    ),
    SEANCE = as.Date(SEANCE, format = "%d%m%Y"),
    SEANCE = format(SEANCE, "%d/%m/%Y")
  )
View(data2015)


# 1. Vérifie que la colonne SEANCE existe

data2016<-read.table(file=file.choose(),header=TRUE)
data2016
data2017<-read.table(file=file.choose(),header=TRUE)
data2017
data2018<-read.table(file=file.choose(),header=TRUE)
data2018
data2019<-read.table(file=file.choose(),header=TRUE)
data2019
data2020<-read.table(file=file.choose(),header=TRUE)
data2020
data2021 <- read.table(file.choose(), header = TRUE, fill = TRUE, sep = "", strip.white = TRUE)
data2021

###data2022

# Lire brut (une seule colonne)
raw <- readLines(file.choose())

# Découper chaque ligne en colonnes, en utilisant ";" comme séparateur
split_data <- strsplit(raw, ";")

# Convertir en data.frame
data2022 <- do.call(rbind, lapply(split_data, trimws)) |> as.data.frame(stringsAsFactors = FALSE)

# La première ligne est l'en-tête
colnames(data2022) <- data2022[1, ]
data2022 <- data2022[-1, ]

# Afficher un aperçu
head(data2022)
str(data2022)
###data 2023


# Lire brut (une seule colonne)
raw <- readLines(file.choose())

# Découper chaque ligne en colonnes, en utilisant ";" comme séparateur
split_data <- strsplit(raw, ";")

# Convertir en data.frame
data2023 <- do.call(rbind, lapply(split_data, trimws)) |> as.data.frame(stringsAsFactors = FALSE)

# La première ligne est l'en-tête
colnames(data2023) <- data2023[1, ]
data2023 <- data2023[-1, ]

# Afficher un aperçu
head(data2023)

# Nouveau nom standard avec 8 colonnes (sans INDICE_OUVERTURE)
noms_colonnes_8 <- c("SEANCE", "CODE_INDICE", "LIB_INDICE", "INDICE_JOUR",
                     "INDICE_VEILLE", "VARIATION_VEILLE",
                     "INDICE_PLUS_HAUT", "INDICE_PLUS_BAS")

# Supprimer la colonne INDICE_OUVERTURE si elle existe (9e colonne)
data2008 <- data2008[, 1:8]
data2009 <- data2009[, 1:8]
data2010 <- data2010[, 1:8]
data2011 <- data2011[, 1:8]
data2012 <- data2012[, 1:8]
data2013 <- data2013[, 1:8]
data2014 <- data2014[, 1:8]
data2015 <- data2015[, 1:8]
data2016 <- data2016[, 1:8]
data2017 <- data2017[, 1:8]
data2018 <- data2018[, 1:8]
data2019 <- data2019[, 1:8]
data2020 <- data2020[, 1:8]
data2021 <- data2021[, 1:8]

# Renommer toutes les colonnes pour être identiques
colnames(data2008) <- noms_colonnes_8
colnames(data2009) <- noms_colonnes_8
colnames(data2010) <- noms_colonnes_8
colnames(data2011) <- noms_colonnes_8
colnames(data2012) <- noms_colonnes_8
colnames(data2013) <- noms_colonnes_8
colnames(data2014) <- noms_colonnes_8
colnames(data2015) <- noms_colonnes_8
colnames(data2016) <- noms_colonnes_8
colnames(data2017) <- noms_colonnes_8
colnames(data2018) <- noms_colonnes_8
colnames(data2019) <- noms_colonnes_8
colnames(data2020) <- noms_colonnes_8
colnames(data2021) <- noms_colonnes_8
colnames(data2022) <- noms_colonnes_8
colnames(data2023) <- noms_colonnes_8

# Fusionner proprement
data_combinee <- rbind(
  data2008, data2009, data2010, data2011,
  data2012, data2013, data2014, data2015,
  data2016, data2017, data2018, data2019,
  data2020, data2021, data2022, data2023
)

# Affichage
View(data_combinee)
summary(data_combinee)
str(data_combinee)

#############"toutes les indices disponibles "
# Extraire toutes les valeurs uniques dans la colonne LIB_INDICE
indices_uniques <- unique(data_combinee$LIB_INDICE)

# Afficher les indices
print(indices_uniques)

# Optionnel : les classer par ordre alphabétique
indices_uniques <- sort(indices_uniques)
print(indices_uniques)

###################### Extraire uniquement les lignes où LIB_INDICE est TUNINDEX


tunindex_data <- subset(data_combinee, LIB_INDICE == "TUNINDEX")

# Vérification
head(tunindex_data)
View(tunindex_data)
class(tunindex_data)
summary(tunindex_data)
str(tunindex_data)
#######################################creation d'une serie temporelle 

# Installer si nécessaire
install.packages("zoo")

# Charger la bibliothèque
library(zoo)

# S'assurer que les types sont corrects
tunindex_data$SEANCE <- as.Date(tunindex_data$SEANCE, format="%d/%m/%Y")
# Supprimer les espaces éventuels
tunindex_data$INDICE_JOUR <- gsub("\\s", "", tunindex_data$INDICE_JOUR)

# Remplacer les virgules par des points (si nécessaire)
tunindex_data$INDICE_JOUR <- gsub(",", ".", tunindex_data$INDICE_JOUR)

# Conversion finale en numérique
tunindex_data$INDICE_JOUR <- as.numeric(tunindex_data$INDICE_JOUR)

summary(tunindex_data)


# Charger les packages nécessaires
library(dplyr)
library(zoo)
library(forecast)
# Convertir en numérique
tunindex_data <- tunindex_data %>% arrange(SEANCE)

# Créer la série temporelle
ts_data <- zoo(tunindex_data$INDICE_JOUR, order.by = tunindex_data$SEANCE)

# Visualiser la série
plot(ts_data, main = "Évolution de l'Indice TUNINDEX", xlab = "Date", ylab = "Indice Jour")
decomp <- decompose(ts(ts_data, frequency = 252))  # Décomposition (252 jours de trading)
plot(decomp)
# Diviser en train et test
train_size <- floor(0.8 * length(ts_data))
train_data <- window(ts_data, end = time(ts_data)[train_size])
test_data <- window(ts_data, start = time(ts_data)[train_size + 1])

# Modèle ARIMA
arima_model <- auto.arima(train_data)
forecast_arima <- forecast(arima_model, h = length(test_data))
rmse_arima <- sqrt(mean((as.numeric(test_data) - as.numeric(forecast_arima$mean))^2, na.rm = TRUE))
print(paste("ARIMA RMSE:", rmse_arima))
checkresiduals(arima_model)

# Modèle ETS
ets_model <- ets(train_data)
forecast_ets <- forecast(ets_model, h = length(test_data))
rmse_ets <- sqrt(mean((as.numeric(test_data) - as.numeric(forecast_ets$mean))^2, na.rm = TRUE))
print(paste("ETS RMSE:", rmse_ets))
checkresiduals(ets_model)

# Choisir le meilleur modèle (exemple basé sur RMSE)
if (rmse_arima < rmse_ets) {
  print("ARIMA est meilleur.")
  final_forecast <- forecast(arima_model, h = 30)
} else {
  print("ETS est meilleur.")
  final_forecast <- forecast(ets_model, h = 30)
}
plot(final_forecast)







