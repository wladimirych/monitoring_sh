# Мониторинг процесса test

Скрипт для мониторинга процесса `test` в Linux. Запускается при старте системы и выполняется каждую минуту.

## Файлы

- **Скрипт:** `monitoring.sh`
- **Сервис:** `monitoring.service` 
- **Таймер:** `monitoring.timer`

## Установка

```bash
# Создать все файлы
sudo nano ./monitoring2.sh
sudo nano /etc/systemd/system/monitoring.service
sudo nano /etc/systemd/system/monitoring.timer

# Активировать
sudo chmod +x /usr/local/bin/monitoring.sh
sudo systemctl daemon-reload
sudo systemctl enable monitoring.timer
sudo systemctl start monitoring.timer



