import 'package:pulumi/pulumi.dart' as pulumi;

/// The original value of the network features type available to the volume at the time it was created.
enum NetworkFeatures(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valueBasicStandard("Basic_Standard"),
  valueStandardBasic("Standard_Basic");

  static NetworkFeatures fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Basic_Standard" => .valueBasicStandard,
    "Standard_Basic" => .valueStandardBasic,
    _ => throw ArgumentError('Unknown NetworkFeatures value: $value'),
  };
}
