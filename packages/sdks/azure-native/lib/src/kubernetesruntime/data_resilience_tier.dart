import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow single data node failure
enum DataResilienceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notDataResilient("NotDataResilient"),
  dataResilient("DataResilient");

  static DataResilienceTier fromValue(String value) => switch (value) {
    "NotDataResilient" => .notDataResilient,
    "DataResilient" => .dataResilient,
    _ => throw ArgumentError('Unknown DataResilienceTier value: $value'),
  };
}
