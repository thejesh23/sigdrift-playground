"""Only importable on Windows: used to show 'unresolved' names elsewhere."""
import winreg  # noqa: F401  (fails to import on Linux and macOS)


def registry_path(key, *, hive="HKCU"):
    return f"{hive}\\{key}"
