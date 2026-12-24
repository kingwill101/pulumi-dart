import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage tier of a server.
enum AzureManagedDiskPerformanceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  p1("P1"),
  p2("P2"),
  p3("P3"),
  p4("P4"),
  p6("P6"),
  p10("P10"),
  p15("P15"),
  p20("P20"),
  p30("P30"),
  p40("P40"),
  p50("P50"),
  p60("P60"),
  p70("P70"),
  p80("P80");

  static AzureManagedDiskPerformanceTier fromValue(String value) =>
      switch (value) {
        "P1" => .p1,
        "P2" => .p2,
        "P3" => .p3,
        "P4" => .p4,
        "P6" => .p6,
        "P10" => .p10,
        "P15" => .p15,
        "P20" => .p20,
        "P30" => .p30,
        "P40" => .p40,
        "P50" => .p50,
        "P60" => .p60,
        "P70" => .p70,
        "P80" => .p80,
        _ => throw ArgumentError(
          'Unknown AzureManagedDiskPerformanceTier value: $value',
        ),
      };
}
