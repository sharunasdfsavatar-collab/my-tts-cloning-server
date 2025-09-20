# Dockerfile для XTTS Voice Cloning - Версия 10.0 ("The Cloner")
# Этот Dockerfile использует самый надежный метод "локальной копии"
# и не зависит от скачивания или менеджеров моделей.

# Используем официальный базовый образ от Coqui
FROM ghcr.io/coqui-ai/tts-cpu

# Копируем папку 'model' со всеми нашими файлами (1.7 ГБ+)
# внутрь Docker-образа. Это происходит во время сборки на Railway.
COPY ./model/ /app/models/

# Жестко указываем, что основной программой для запуска должен быть именно tts-server,
# чтобы обойти проблему с ENTRYPOINT.
ENTRYPOINT ["/usr/local/bin/tts-server"]

# Указываем прямые пути к скопированным файлам модели, конфига и словаря.
# Сервер XTTS требует указания и TTS, и Vocoder путей, хотя для XTTSv2 это один и тот же файл.
# Этот набор аргументов гарантирует запуск в режиме ожидания семпла голоса от клиента.
CMD [ \
    "--model_path", "/app/models/model.pth", \
    "--config_path", "/app/models/config.json", \
    "--vocoder_path", "/app/models/model.pth", \
    "--vocoder_config_path", "/app/models/config.json" \
]