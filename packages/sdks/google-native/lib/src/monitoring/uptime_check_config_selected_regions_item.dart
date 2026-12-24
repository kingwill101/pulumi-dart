import 'package:pulumi/pulumi.dart' as pulumi;

enum UptimeCheckConfigSelectedRegionsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regionUnspecified("REGION_UNSPECIFIED"),
  usa("USA"),
  europe("EUROPE"),
  southAmerica("SOUTH_AMERICA"),
  asiaPacific("ASIA_PACIFIC"),
  usaOregon("USA_OREGON"),
  usaIowa("USA_IOWA"),
  usaVirginia("USA_VIRGINIA");

  static UptimeCheckConfigSelectedRegionsItem fromValue(String value) =>
      switch (value) {
        "REGION_UNSPECIFIED" => .regionUnspecified,
        "USA" => .usa,
        "EUROPE" => .europe,
        "SOUTH_AMERICA" => .southAmerica,
        "ASIA_PACIFIC" => .asiaPacific,
        "USA_OREGON" => .usaOregon,
        "USA_IOWA" => .usaIowa,
        "USA_VIRGINIA" => .usaVirginia,
        _ => throw ArgumentError(
          'Unknown UptimeCheckConfigSelectedRegionsItem value: $value',
        ),
      };
}
