from typing import Sequence


def process_batch(
    times: Sequence[float],
    pressures: Sequence[float],
    ema_alpha: float,
    sdt_dev_limit: float,
) -> tuple[list[float], list[float]]: ...


class PyEdgePipeline:
    def __init__(self, ema_alpha: float, sdt_dev_limit: float) -> None: ...

    def process_sample(self, timestamp: float, pressure: float) -> tuple[float, float] | None: ...

    def flush(self) -> tuple[float, float] | None: ...
