import 'package:pulumi/pulumi.dart' as pulumi;

enum ResourceTypeExtendedLocationPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  all("All");

  static ResourceTypeExtendedLocationPolicy fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .notSpecified,
        "All" => .all,
        _ => throw ArgumentError(
          'Unknown ResourceTypeExtendedLocationPolicy value: $value',
        ),
      };
}
