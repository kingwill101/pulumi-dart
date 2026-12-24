import 'package:pulumi/pulumi.dart' as pulumi;

/// The pull policy of the image.
enum AkriConnectorsImagePullPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  always("Always"),
  ifNotPresent("IfNotPresent"),
  never_("Never");

  static AkriConnectorsImagePullPolicy fromValue(String value) =>
      switch (value) {
        "Always" => .always,
        "IfNotPresent" => .ifNotPresent,
        "Never" => .never_,
        _ => throw ArgumentError(
          'Unknown AkriConnectorsImagePullPolicy value: $value',
        ),
      };
}
