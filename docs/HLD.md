# High-Level Design (HLD) — Flutter Shop Case

## Architecture Overview

```mermaid
graph TB
    subgraph PresentationLayer["Presentation Layer"]
        HomePage -->|Auth Success| Nav
        LandingPage -->|Nav| ItemsPage
        LandingPage -->|Nav| CheckoutPage
        LandingPage -->|Nav| ProfilePage
        ItemsPage -->|Nav| CheckoutPage
        ProfilePage -->|Sign Out| HomePage
    end

    subgraph StateManagement["State Management Provider"]
        AuthProvider
        ProductProvider
        CartProvider
        ThemeProvider
        NavigationProvider
    end

    subgraph Services["Services"]
        AuthService
        ProductService
        CartService
        ThemeService
        BackgroundTaskService
    end

    subgraph Models["Models"]
        UserModel
        ProductModel
        CartItemModel
    end

    subgraph Storage["Storage"]
        SharedPreferences
    end

    PresentationLayer -->|Consume| StateManagement
    StateManagement -->|Call| Services
    Services -->|Map To/From| Models
    Services -->|Cache/Read| Storage
```

---

## Component State Diagrams

### 1. Authentication Flow

```mermaid
stateDiagram-v2
    [*] --> AppInit: runApp()
    AppInit --> CheckSession: ThemeProvider.init()
    CheckSession --> Loading: AuthProvider.init()

    state Loading {
        [*] --> RestoringSession
        RestoringSession --> SessionFound: Has cached session
        RestoringSession --> NoSession: No cached session
    }

    Loading --> Authenticated: SessionFound
    Loading --> Unauthenticated: NoSession

    state Unauthenticated {
        [*] --> SignInForm
        SignInForm --> SignUpForm: Switch tab
        SignUpForm --> SignInForm: Switch tab
    }

    Unauthenticated --> Authenticating: Submit form
    Authenticating --> Authenticated: Success
    Authenticating --> Unauthenticated: Failed

    state Authenticated {
        [*] --> LandingPage
        LandingPage --> ItemsPage: Bottom nav / Category tap / See All / Search Enter
        ItemsPage --> LandingPage: Bottom nav
        CheckoutPage --> LandingPage: Bottom nav
        ProfilePage --> LandingPage: Bottom nav
        LandingPage --> CheckoutPage: Cart icon
        ItemsPage --> CheckoutPage: Go to cart
    }

    Authenticated --> Unauthenticated: Sign Out

    state Authenticating {
        [*] --> Sending
        Sending --> Success
        Sending --> Error
    }

    Success --> Authenticated
    Error --> Unauthenticated
    SessionFound --> Authenticated
    NoSession --> Unauthenticated
```

### 2. Product Data & Search Flow

```mermaid
stateDiagram-v2
    [*] --> ProductProviderInit: App starts
    ProductProviderInit --> LoadingProducts: init() called
    ProductProviderInit --> LoadingCategories

    state LoadingProducts {
        [*] --> FetchFromService
        FetchFromService --> ParseMockData
        ParseMockData --> ProductsLoaded
    }

    state LoadingCategories {
        [*] --> ExtractFromProducts
        ExtractFromProducts --> CategoriesLoaded
    }

    LoadingProducts --> ProductsLoaded: Success
    LoadingProducts --> ProductsError: Failed

    ProductsLoaded --> FilterByCategory: Select category
    ProductsLoaded --> DisplayAll: No filter
    ProductsLoaded --> SearchResults: User types search (Relevance sorted)

    FilterByCategory --> ProductsLoaded: Results
    DisplayAll --> FilterByCategory: User selects
    FilterByCategory --> DisplayAll: User clears
    SearchResults --> ProductsLoaded: Results (Name > Desc > Cat)
    SearchResults --> NoResults: No match
    NoResults --> SearchResults: User modifies query
    NoResults --> DisplayAll: Clear search (Return Home)

    ProductsLoaded --> [*]
    ProductsError --> Retry: User taps retry
    Retry --> LoadingProducts
```

### 3. Cart State Flow

```mermaid
stateDiagram-v2
    [*] --> EmptyCart: CartProvider created

    EmptyCart --> HasItems: addItem()
    HasItems --> HasItems: addItem() same product
    HasItems --> EmptyCart: removeItem() last
    HasItems --> HasItems: incrementQuantity()
    HasItems --> HasItems: decrementQuantity()
    HasItems --> EmptyCart: clear()
    HasItems --> HasItems: updateQuantity()
    HasItems --> HasItems: decrementQuantity() qty > 1
    HasItems --> EmptyCart: decrementQuantity() qty = 1
    HasItems --> EmptyCart: updateQuantity() qty <= 0

    state HasItems {
        [*] --> Calculating
        Calculating --> TotalComputed: totalPrice
        Calculating --> TotalComputed: totalItems
    }

    TotalComputed --> [*]
```

### 4. Theme State Flow

```mermaid
stateDiagram-v2
    [*] --> SystemDefault: ThemeProvider.init()
    SystemDefault --> LoadPreference: Get from SharedPreferences

    LoadPreference --> LightMode: Saved 'light'
    LoadPreference --> DarkMode: Saved 'dark'
    LoadPreference --> SystemDefault: Saved 'system' or none

    LightMode --> DarkMode: User selects dark
    LightMode --> SystemDefault: User selects system
    DarkMode --> LightMode: User selects light
    DarkMode --> SystemDefault: User selects system
    SystemDefault --> LightMode: User selects light
    SystemDefault --> DarkMode: User selects dark

    LightMode --> SaveLight: setThemeMode(light)
    DarkMode --> SaveDark: setThemeMode(dark)
    SystemDefault --> SaveSystem: setThemeMode(system)

    SaveLight --> SharedPreferences
    SaveDark --> SharedPreferences
    SaveSystem --> SharedPreferences

    SharedPreferences --> LightMode: Persisted
    SharedPreferences --> DarkMode: Persisted
    SharedPreferences --> SystemDefault: Persisted
```

### 5. Navigation State Flow

```mermaid
stateDiagram-v2
    [*] --> MainNavigationWrapper

    state MainNavigationWrapper {
        AuthCheck --> HomePage: !isAuthenticated
        AuthCheck --> MainApp: isAuthenticated

        [*] --> AuthCheck
    }

    state MainApp {
        [*] --> LandingPage: Default index 0
        LandingPage --> ItemsPage: Index 1
        ItemsPage --> LandingPage: Index 0
        LandingPage --> CheckoutPage: Index 2
        ItemsPage --> CheckoutPage: Index 2
        CheckoutPage --> LandingPage: Index 0
        LandingPage --> ProfilePage: Index 3
        ItemsPage --> ProfilePage: Index 3
        CheckoutPage --> ProfilePage: Index 3
        ProfilePage --> LandingPage: Index 0
    }

    HomePage --> MainApp: Sign in success
    MainApp --> HomePage: Sign out

    state NavigationProvider {
        [*] --> Index0: Default
        Index0 --> Index1: Tap Items / See All / Search Enter
        Index0 --> Index2: Tap Cart
        Index0 --> Index3: Tap Profile
        Index1 --> Index0: Tap Home / Clear search (always on Home)
        Index1 --> Index2: Tap Cart
        Index1 --> Index3: Tap Profile
        Index2 --> Index0: Tap Home / Browse Products / Clear search (always on Home)
        Index2 --> Index1: Tap Items
        Index2 --> Index3: Tap Profile
        Index3 --> Index0: Tap Home / Clear search (always on Home)
        Index3 --> Index1: Tap Items
        Index3 --> Index2: Tap Cart
    }
```

### 6. Checkout Flow

```mermaid
stateDiagram-v2
    [*] --> CheckoutPage: Navigate from cart/landing

    state CheckoutPage {
        [*] --> CheckCart
        CheckCart --> EmptyCartState: Cart empty
        CheckCart --> CartItemsList: Has items

        EmptyCartState --> BrowseProducts: Tap "Browse Products"
        BrowseProducts --> [*]

        CartItemsList --> AdjustQuantity: +/- buttons
        AdjustQuantity --> CartItemsList: Updated
        CartItemsList --> RemoveItem: Delete button
        RemoveItem --> CartItemsList: Updated
        RemoveItem --> EmptyCartState: Last item removed

        CartItemsList --> Processing: Tap "Proceed to Payment"
        Processing --> OrderSuccess: 2s delay
        OrderSuccess --> CartCleared: clear() called
        CartCleared --> NavigateHome: NavigationProvider.goToHome()
        NavigateHome --> ShowSuccessSnackBar
        ShowSuccessSnackBar --> [*]
    }

    CheckoutPage --> [*]: Navigate back
```

### 7. Background Task Lifecycle

```mermaid
stateDiagram-v2
    [*] --> BackgroundTaskService: main() called
    BackgroundTaskService --> Running: startPeriodicTask()

    state Running {
        [*] --> Idle
        Idle --> Executing: Timer triggers (5 min)
        Executing --> IsolateSpawn: compute()
        IsolateSpawn --> CacheCleanup
        CacheCleanup --> AnalyticsSync
        AnalyticsSync --> DataPrefetch
        DataPrefetch --> Complete
        Complete --> Idle
    }

    Running --> Stopped: stopPeriodicTask()
    Stopped --> Running: startPeriodicTask() again
    Running --> [*]: App terminated
```

### 8. Session Cache Flow

```mermaid
stateDiagram-v2
    [*] --> NoSession

    NoSession --> SessionSaved: signIn/signUp success
    SessionSaved --> SharedPreferences: saveSession()

    state SharedPreferences {
        [*] --> WriteData
        WriteData --> user_session: UserModel JSON
        WriteData --> is_logged_in: true
        WriteData --> session_timestamp: ISO 8601
    }

    SessionSaved --> SessionRestored: getCachedSession()
    SessionRestored --> ActiveSession: Data valid
    SessionRestored --> NoSession: Data missing/corrupt

    ActiveSession --> SessionCleared: signOut()
    SessionCleared --> SharedPreferencesClear: remove keys
    SharedPreferencesClear --> NoSession

    WriteData --> [*]
    user_session --> [*]
    is_logged_in --> [*]
    session_timestamp --> [*]
```

---

## File Structure Map

```
lib/
├── main.dart                          # Entry point, theme definitions, provider setup
├── models/
│   ├── user.dart                      # UserModel: fromJson, toJson, copyWith
│   ├── product.dart                   # ProductModel: fromJson, toJson, copyWith
│   ├── cart_item.dart                 # CartItemModel: totalPrice, fromJson, toJson
│   └── models.dart                    # Barrel export
├── services/
│   ├── auth_service.dart              # NOTE: Network request placeholders for /auth/login, /auth/register
│   ├── product_service.dart           # NOTE: Network request placeholders for /products, /categories
│   ├── cart_service.dart              # Local cart operations (no network yet)
│   ├── theme_service.dart             # SharedPreferences get/set for theme mode
│   ├── background_task_service.dart   # IMPORTANT: Isolate.compute() background tasks
│   └── services.dart                  # Barrel export
├── providers/
│   ├── auth_provider.dart             # Auth state: signIn, signUp, signOut, session check
│   ├── product_provider.dart          # Product state: load, filter by category, search query
│   ├── cart_provider.dart             # Cart state: add, remove, quantity ops, clear
│   ├── theme_provider.dart            # Theme state: light/dark/system, persist
│   ├── navigation_provider.dart       # Navigation state: bottom nav tab index, tab change listener
│   └── providers.dart                 # Barrel export
├── pages/
│   ├── home/
│   │   ├── home_page.dart             # Sign-in/Sign-up tab form, demo credentials
│   │   └── widgets/
│   │       ├── sign_in_form.dart      # Username + password form (prefilled: demouser)
│   │       └── sign_up_form.dart      # Full registration form
│   ├── landing/
│   │   └── landing_page.dart          # Banner, categories, search bar, popular products grid
│   ├── items/
│   │   └── items_page.dart            # Search bar, category filter chips + product grid
│   ├── profile/
│   │   └── profile_page.dart          # User info, menu items, theme selector, sign out
│   ├── checkout/
│   │   └── checkout_page.dart         # Cart items, quantity controls, payment button
│   └── pages.dart                     # Barrel export
└── widgets/
    └── main_navigation_wrapper.dart   # Conditional routing: auth vs main app, IndexedStack + NavigationProvider
```

---

## Data Fetch Reference

| Feature | File | Method | API Endpoint |
|---------|------|--------|-------------|
| Search products (local) | `product_provider.dart` | `setSearchQuery()`, `clearSearch()` | N/A (local filter) |
| Fetch popular items | `product_service.dart` | `getPopularProducts()` | `GET /products/popular` |
| Fetch all products | `product_service.dart` | `getProducts()` | `GET /products` |
| Fetch products by category | `product_service.dart` | `getProductsByCategory()` | `GET /products?category=` |
| Fetch categories | `product_service.dart` | `getCategories()` | `GET /categories` |
| Sign in | `auth_service.dart` | `signIn()` | `POST /auth/login` |
| Sign up | `auth_service.dart` | `signUp()` | `POST /auth/register` |
| Save session | `auth_service.dart` | `saveSession()` | Local (SharedPreferences) |
| Restore session | `auth_service.dart` | `getCachedSession()` | Local (SharedPreferences) |
| Theme preference | `theme_service.dart` | `getThemeMode()` / `setThemeMode()` | Local (SharedPreferences) |

See `docs/BACKEND_DATA_FETCH.md` for full API contract details.
