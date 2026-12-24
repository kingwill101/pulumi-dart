import 'package:pulumi/pulumi.dart' as pulumi;

enum AvailabilityZonePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  singleZoned("SingleZoned"),
  multiZoned("MultiZoned");

  static AvailabilityZonePolicy fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "SingleZoned" => .singleZoned,
    "MultiZoned" => .multiZoned,
    _ => throw ArgumentError('Unknown AvailabilityZonePolicy value: $value'),
  };
}
