# Tworzenie obrazu jump-host

## Wymagania wstępne

Przed przystąpieniem do tworzenia obrazu należy spełnić następujące wymagania.
Konfiguracja wymaga dostępu do środowiska Azure oraz podstawowych narzędzi
do zarządzania infrastrukturą jako kodem. Wszystkie zasoby są tworzone w
istniejącej grupie zasobów, co pozwala na integrację z pozostałymi laboratoriami
i uniknięcie konfliktów nazw.

* Packer w wersji 1.10 lub nowszej
* Azure CLI zainstalowany i skonfigurowany z aktywną subskrypcją
* Istniejąca grupa zasobów `azpkbc-rg-advanced-labs` w regionie France Central
* Aktywne logowanie Azure CLI (`az login`) z skonfigurowaną subskrypcją
* Klucz SSH typu ed25519 dostępny w lokalizacji `~/.ssh/id_ed25519_az.pub`

## Konfiguracja

### Plik .env (zalecany)

Skopiuj `.env` i zaktualizuj wartości:

```bash
cp .env .env.local  # lub edytuj bezpośrednio .env
```

Przykładowa konfiguracja w `.env`:

```bash
# Resource Configuration
RESOURCE_GROUP_NAME=azpkbc-rg-advanced-labs
LOCATION=francecentral

# VM Configuration
VM_PREFIX=azpkbc-lab09b
VM_SIZE=Standard_B1s

# Gallery Configuration
GALLERY_NAME=shared_image_gallery
IMAGE_NAME=azpkbc-lab09b-jump-host
IMAGE_VERSION=1.0.0

# Build Configuration
END_OF_LIFE_MONTHS=6
RECOMMENDED_VCPUS_MIN=1
RECOMMENDED_VCPUS_MAX=2
RECOMMENDED_MEMORY_MIN=1
RECOMMENDED_MEMORY_MAX=4
```

### Alternatywa: variables.pkrvars.hcl

Można też używać tradycyjnego formatu Packer:

```hcl
subscription_id     = "your-subscription-id"
resource_group_name = "azpkbc-rg-advanced-labs"
location            = "francecentral"
gallery_name        = "shared_image_gallery"
vm_prefix           = "azpkbc-lab09b"
image_name          = "azpkbc-lab09b-jump-host"
vm_size             = "Standard_B1s"
```

## Uruchamianie

### Z Bash + .env (zalecane)

```bash
chmod +x build-image.sh
./build-image.sh
```

### Ręcznie z Packer

```bash
# Z .env (przez export)
set -a && source .env && set +a
packer build jump-host.pkr.hcl

# Lub z variables.pkrvars.hcl
packer build -var-file variables.pkrvars.hcl jump-host.pkr.hcl
```

## Architektura rozwiązania

### Pliki konfiguracyjne

**`jump-host.pkr.hcl`** - Główny plik konfiguracyjny Packer

* Definiuje źródło Azure ARM dla maszyny wirtualnej Debian 12
* Konfiguruje Shared Image Gallery jako miejsce docelowe
* Zawiera provisioners do instalacji oprogramowania i konfiguracji systemu
* Używa zmiennych środowiskowych i lokalnych dla konfiguracji SSH

**`build-image.sh`** - Skrypt automatyzacji budowania

* Ładuje konfigurację z pliku `.env`
* Pobiera najnowszą wersję obrazu z Shared Image Gallery
* Automatycznie inkrementuje numer wersji
* Uruchamia Packer z odpowiednimi parametrami
* Aktualizuje metadane obrazu po zbudowaniu

**`.env`** - Konfiguracja środowiska

* Zawiera wszystkie zmienne środowiskowe potrzebne do budowania
* Ładowany automatycznie przez `build-image.sh`
* Można go bezpiecznie dodać do `.gitignore`

### Skrypty provisioners

**`scripts/setup-system.sh`** - Konfiguracja systemu podstawowego

* Aktualizuje system Debian i instaluje podstawowe narzędzia
* Instaluje Azure CLI, narzędzia monitorowania (htop, btop)
* Konfiguruje SSH dla użytkownika packer
* Wyłącza root login i wymusza uwierzytelnianie kluczem

**`scripts/cleanup.sh`** - Czyszczenie systemu

* Usuwa tymczasowe pliki i historię
* Przygotowuje obraz do dystrybucji

**`scripts/ssh-config.sh`** - Dodatkowa konfiguracja SSH

* Dalsze dostosowanie ustawień SSH

### Przepływ budowania

1. **Przygotowanie:** `build-image.sh` ładuje `.env` i sprawdza dostępność Azure
2. **Inicjalizacja:** Packer pobiera wymagane pluginy
3. **Budowanie VM:** Tworzy tymczasową maszynę wirtualną w Azure
4. **Provisioning:** Wykonuje skrypty instalacyjne na VM
5. **Przechwytywanie:** Tworzy obraz w Shared Image Gallery
6. **Czyszczenie:** Usuwa tymczasowe zasoby
7. **Aktualizacja metadanych:** Ustawia datę końca życia i rekomendacje

### Bezpieczeństwo

* SSH klucze zarządzane przez Packer
* Root login wyłączony
* Uwierzytelnianie tylko kluczem SSH
* Tymczasowe zasoby automatycznie usuwane
* Obrazy wersjonowane w Shared Image Gallery
