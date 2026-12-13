FROM freqtradeorg/freqtrade:stable
WORKDIR /freqtrade
COPY --chown=ftuser:ftuser user_data/strategies/ /freqtrade/user_data/strategies/
COPY --chown=ftuser:ftuser user_data/config.example.json /freqtrade/user_data/config.json
CMD ["trade", "--db-url", "sqlite:////freqtrade/user_data/data/tradesv3.sqlite", "--config", "/freqtrade/user_data/config.json", "--strategy", "SampleStrategy"]
