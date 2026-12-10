"""Locale formatting overrides for Ukrainian ('uk').

Preserve dot-separated numeric formatting without thousand separators so HTML
numeric inputs, inline CSS percentages, and JavaScript numeric datasets do not
break when switching the UI language to Ukrainian.
"""

DECIMAL_SEPARATOR = "."
THOUSAND_SEPARATOR = ""
NUMBER_GROUPING = 0
