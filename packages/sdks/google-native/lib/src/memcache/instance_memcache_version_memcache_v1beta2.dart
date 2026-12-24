import 'package:pulumi/pulumi.dart' as pulumi;

/// The major version of Memcached software. If not provided, latest supported version will be used. Currently the latest supported major version is `MEMCACHE_1_5`. The minor version will be automatically determined by our system based on the latest supported minor version.
enum InstanceMemcacheVersionMemcacheV1beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  memcacheVersionUnspecified("MEMCACHE_VERSION_UNSPECIFIED"),
  memcache15("MEMCACHE_1_5"),
  memcache1615("MEMCACHE_1_6_15");

  static InstanceMemcacheVersionMemcacheV1beta2 fromValue(String value) =>
      switch (value) {
        "MEMCACHE_VERSION_UNSPECIFIED" => .memcacheVersionUnspecified,
        "MEMCACHE_1_5" => .memcache15,
        "MEMCACHE_1_6_15" => .memcache1615,
        _ => throw ArgumentError(
          'Unknown InstanceMemcacheVersionMemcacheV1beta2 value: $value',
        ),
      };
}
