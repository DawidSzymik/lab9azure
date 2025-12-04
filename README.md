# Jump host

## Dlaczego jump-host zamiast Azure Bastion

W laboratorium wykorzystujemy własną maszynę wirtualną jako jump-host zamiast
usługi Azure Bastion z następujących powodów:

* **Koszty**: Azure Bastion generuje dodatkowe koszty, podczas gdy jump-host
  może być uruchomiony jako tańsza maszyna wirtualna lub instancja spot
* **Edukacyjne korzyści**: Studenci poznają praktyki zarządzania maszynami
  wirtualnymi, konfiguracji bezpieczeństwa SSH oraz instalacji narzędzi
* **Większa kontrola**: Możliwość instalacji własnych narzędzi, skryptów
  i konfiguracji środowiska pracy
* **Ograniczenia budżetowe**: W ramach Azure for Students preferujemy rozwiązania
  minimalizujące koszty przy zachowaniu funkcjonalności
* **Praktyka bezpieczeństwa**: Konfiguracja SSH bez haseł, hardening systemu
  i monitorowanie dostępu

Jump-host stanowi praktyczne rozwiązanie łączące cele edukacyjne z wymaganiami
ekonomicznych dla studenckich laboratoriów.

### Porównanie kosztów

Wykorzystujemy maszynę wirtualną Standard_B1s (1 vCPU, 1 GB RAM) zamiast
Azure Bastion Basic:

* **VM Standard_B1s**: około 0,012 USD/godzinę (West Europe)
* **Azure Bastion Basic**: około 0,19 USD/godzinę + koszty transferu danych

Przy ciągłym działaniu (24/7 przez miesiąc), jump-host kosztuje około 8,64 USD,
podczas gdy Azure Bastion Basic - około 136,80 USD. Różnica pozwala na
uruchomienie dodatkowych zasobów w ramach budżetu studenckiego.
