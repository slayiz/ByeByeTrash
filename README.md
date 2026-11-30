# 🗑️ Bye Bye Trash Utility

Lightweight, safe, and colorful batch utility for cleaning temporary files, browser caches, GPU shaders, and system logs in Windows 10/11.

Легкая и безопасная утилита на базе Batch/PowerShell для быстрой очистки временных файлов, кэша браузеров, шейдеров видеокарт и системных логов в Windows 10/11.

---

## ✨ Features / Возможности

* **Real-time Size Scanner:** Calculates exact size (in GB) across all 20 categories before deletion.  
  *Сканер размера в реальном времени:* подсчитывает точный объем (в ГБ) по всем 20 категориям перед удалением.
* **Safe by Design:** Never touches personal files, game saves, browser passwords, or browsing history.  
  *Полная безопасность:* не затрагивает личные файлы, сохранения игр, пароли и историю браузеров.
* **20 Cleanup Categories / 20 категорий очистки:**
  * **System & Updates:** `%TEMP%`, `Windows\Temp`, `SystemTemp`, `SoftwareDistribution`, `Delivery Optimization`, `INetCache`
  * **Browsers:** Google Chrome, Microsoft Edge, Yandex Browser, Opera, Brave, Mozilla Firefox
  * **GPU & Games:** NVIDIA (`DXCache` / `GLCache` / `NV_Cache`), AMD, DirectX (`D3DSCache`), Steam, Epic Games, Discord
  * **Logs & Maintenance:** Windows Error Reporting (`WER`), Crash Dumps (`Minidump`), CBS/DISM logs, `Thumbcache`, Windows Defender scan history, DNS flush & Recycle Bin
* **Accidental Deletion Protection:** Requires typing `Bye Bye Trash` to confirm cleanup.  
  *Защита от случайного удаления:* для запуска очистки требуется вручную ввести фразу `Bye Bye Trash`.

---

## 🚀 How to Use / Как использовать

1. Run the downloaded `.bat` file (it will automatically request **Administrator privileges**).  
   *Запустите скачанный `.bat` файл (скрипт автоматически запросит права администратора).*
2. Wait 3–5 seconds for the disk space scan to complete.  
   *Подождите 3–5 секунд, пока завершится сканирование разделов.*
3. Enter a category number (`1–20`) or **`A`** to clean everything at once, then type `Bye Bye Trash` to confirm.  
   *Введите номер раздела (`1–20`) или `A` для полной очистки, затем введите `Bye Bye Trash` для подтверждения.*

> **Note / Примечание:** Close your browsers and Discord before running the cleanup so Windows doesn't lock active cache files.  
> *Закройте браузеры и Discord перед очисткой, чтобы Windows не блокировала используемые файлы кэша.*
>
---
## 📥 Download / Скачать

👉 **[Go to Releases Page / Перейти на страницу релизов (v1.0.0)](https://github.com/slayiz/ByeByeTrash/releases)**

