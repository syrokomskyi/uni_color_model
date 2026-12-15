# Color Converters

Principles:

1. Converter names follow the implemented `[model][type][depth]To[model][type][depth][structure][tone]` scheme.
2. Conversions are exposed as getters rather than zero-argument methods.
3. Input normalization lives in one place so integer, object, list, and validator views cannot diverge.
