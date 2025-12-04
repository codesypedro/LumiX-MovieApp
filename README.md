# 🎬 LumiX — Movie Discovery App  
Aplicativo iOS desenvolvido em **SwiftUI**, integrado à **TMDB API**, com arquitetura limpa, busca em tempo real e sistema de **Favoritos persistido em Core Data**.

---

## 🚀 Tecnologias Utilizadas

<p align="left">
<img src="https://img.shields.io/badge/Swift-5.10-orange?logo=swift" />
<img src="https://img.shields.io/badge/SwiftUI-iOS%2017-blue?logo=swift" />
<img src="https://img.shields.io/badge/TMDB%20API-v3-green" />
<img src="https://img.shields.io/badge/Core%20Data-persistence-lightgrey" />
<img src="https://img.shields.io/badge/Architecture-MVVM-blueviolet" />
</p>

---

## 📱 Funcionalidades

### 🔎 **Busca de Filmes**
- Busca instantânea usando a TMDB API  
- Resultados paginados e carregados dinamicamente  
- Interface moderna com SearchBar customizada  

### 🎞 **Categorias**
- Popular  
- Top Rated  
- Upcoming  
- Now Playing  

### 📄 **Detalhes do Filme**
- Poster em alta resolução  
- Nota (IMDB-style)  
- Ano de lançamento  
- Descrição  
- Botão “Favoritar”  

### ⭐ **Favoritos com Core Data**
- Persistência local real  
- Filmes permanecem salvos mesmo após encerrar o app  
- Exibição separada na aba “Favoritos”  

### 🧩 **Arquitetura**
- **MVVM** (Model–View–ViewModel)  
- Camadas separadas:
  - `/Models`
  - `/Views`
  - `/ViewModels`
  - `/Services`
  - CoreDataManager com singleton seguro  

### 🎨 **UI/UX**
- SwiftUI 100% nativo  
- LazyVGrid responsivo  
- ScrollView com categorias  
- Navegação moderna com NavigationStack  

---

## 🖥 Estrutura do Projeto

MovieApp/
│
├── Models/
│ ├── Movie.swift
│ └── MovieResponse.swift
│
├── Services/
│ └── MovieService.swift
│
├── ViewModels/
│ ├── MovieListViewModel.swift
│ └── MovieDetailViewModel.swift
│
├── Views/
│ ├── MovieListView.swift
│ ├── MovieDetailView.swift
│ ├── MovieCard.swift
│ ├── SearchBar.swift
│ └── FavoritesView.swift
│
├── CoreDataManager.swift
└── MovieAppDataModel.xcdatamodeld


---

## 🗄 Persistência (Core Data)

O app salva localmente:

| Campo | Tipo |
|-------|------|
| id | Int64 |
| title | String |
| posterPath | String |
| voteAverage | Double |
| releaseDate | String |
| overview | String (opcional) |

A persistência acontece via:

```swift
func addFavorite(movie: Movie)
func removeFavorite(id: Int)
func isFavorite(id: Int) -> Bool
func getFavorites() -> [FavoriteMovie]


▶️ Como Rodar

Clone o repositório:
git clone https://github.com/codesypedro/LumiX-MovieApp.git

Abra no Xcode
open MovieApp.xcodeproj

Execute no simulador:
⌘ + R


