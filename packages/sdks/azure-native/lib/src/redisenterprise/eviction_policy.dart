import 'package:pulumi/pulumi.dart' as pulumi;

/// Redis eviction policy - default is VolatileLRU
enum EvictionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllKeysLFU("AllKeysLFU"),
  valueAllKeysLRU("AllKeysLRU"),
  valueAllKeysRandom("AllKeysRandom"),
  valueVolatileLRU("VolatileLRU"),
  valueVolatileLFU("VolatileLFU"),
  valueVolatileTTL("VolatileTTL"),
  valueVolatileRandom("VolatileRandom"),
  valueNoEviction("NoEviction");

  static EvictionPolicy fromValue(String value) => switch (value) {
    "AllKeysLFU" => .valueAllKeysLFU,
    "AllKeysLRU" => .valueAllKeysLRU,
    "AllKeysRandom" => .valueAllKeysRandom,
    "VolatileLRU" => .valueVolatileLRU,
    "VolatileLFU" => .valueVolatileLFU,
    "VolatileTTL" => .valueVolatileTTL,
    "VolatileRandom" => .valueVolatileRandom,
    "NoEviction" => .valueNoEviction,
    _ => throw ArgumentError('Unknown EvictionPolicy value: $value'),
  };
}
