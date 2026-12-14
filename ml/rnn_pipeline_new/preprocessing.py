from __future__ import annotations

from dataclasses import dataclass

import numpy as np
import pandas as pd

HORIZON = 40
FEATURE_COLS = [
    "close_lag_1",
    "ma_5",
    "returns_1d",
    "ma_10",
    "ma_20",
    "volatility_10",
    "rsi_14",
    "macd",
    "macd_signal",
]
TARGET_COL = "target_close_40d"
TRAIN_CUTOFF = "2025-01-01"
VAL_START = "2025-01-01"
VAL_TARGET_END = "2025-12-31"


@dataclass
class TickerSplit:
    ticker: str
    train: pd.DataFrame
    val: pd.DataFrame
    forecast_input: pd.DataFrame
    n_rows: int
    trainable: pd.DataFrame
    is_train: np.ndarray
    is_val: np.ndarray
    feature_history: pd.DataFrame


def load_all_data(data_path: str) -> pd.DataFrame:
    """Load the cleaned data file from the ``data/`` folder."""
    df = pd.read_csv(data_path)
    df["date"] = pd.to_datetime(df["date"])
    df["close"] = pd.to_numeric(df["close"], errors="coerce")
    df = df.dropna(subset=["date", "close", "ticker"])
    df = df.sort_values(["ticker", "date"]).reset_index(drop=True)
    return df


def preprocess_ticker(ticker_df: pd.DataFrame) -> TickerSplit:
    """Build features, target and the temporal split for one ticker."""
    ticker = str(ticker_df["ticker"].iloc[0])
    history = ticker_df.sort_values("date").reset_index(drop=True).copy()

    history["close_lag_1"] = history["close"].shift(1)
    history["ma_5"] = history["close"].rolling(window=5).mean()
    history["returns_1d"] = history["close"].pct_change()
    history["ma_10"] = history["close"].rolling(window=10).mean()
    history["ma_20"] = history["close"].rolling(window=20).mean()
    history["volatility_10"] = history["returns_1d"].rolling(window=10).std()

    delta = history["close"].diff()
    gain = delta.clip(lower=0).ewm(alpha=1 / 14, adjust=False).mean()
    loss = (-delta.clip(upper=0)).ewm(alpha=1 / 14, adjust=False).mean()
    history["rsi_14"] = (100 - 100 / (1 + gain / loss)).clip(0, 100)

    ema12 = history["close"].ewm(span=12, adjust=False).mean()
    ema26 = history["close"].ewm(span=26, adjust=False).mean()
    history["macd"] = ema12 - ema26
    history["macd_signal"] = history["macd"].ewm(span=9, adjust=False).mean()

    history["target_close_40d"] = history["close"].shift(-HORIZON)
    history["target_date_40d"] = history["date"].shift(-HORIZON)

    trainable = history.dropna(
        subset=FEATURE_COLS + [TARGET_COL, "target_date_40d"]
    ).reset_index(drop=True).copy()

    is_train = (trainable["target_date_40d"] < TRAIN_CUTOFF).values
    is_val = (
        (trainable["date"] >= VAL_START)
        & (trainable["target_date_40d"] <= VAL_TARGET_END)
    ).values

    train = trainable[is_train].copy()
    val = trainable[is_val].copy()

    history_2025 = history[
        (history["date"] <= VAL_TARGET_END)
    ].dropna(subset=FEATURE_COLS)
    forecast_input = (
        history_2025.tail(1).copy() if not history_2025.empty else history.tail(0).copy()
    )

    return TickerSplit(
        ticker=ticker,
        train=train,
        val=val,
        forecast_input=forecast_input,
        n_rows=len(history),
        trainable=trainable,
        is_train=is_train,
        is_val=is_val,
        feature_history=history_2025.reset_index(drop=True).copy(),
    )
