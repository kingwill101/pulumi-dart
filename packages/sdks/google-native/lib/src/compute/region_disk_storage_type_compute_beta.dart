import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] Storage type of the persistent disk.
enum RegionDiskStorageTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hdd("HDD"),
  ssd("SSD");

  static RegionDiskStorageTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "HDD" => .hdd,
        "SSD" => .ssd,
        _ => throw ArgumentError(
          'Unknown RegionDiskStorageTypeComputeBeta value: $value',
        ),
      };
}
