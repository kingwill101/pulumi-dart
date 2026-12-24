import 'package:pulumi/pulumi.dart' as pulumi;

enum AKSVolumeTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureDisk("AzureDisk"),
  valueAzureFileShareSMB("AzureFileShareSMB");

  static AKSVolumeTypes fromValue(String value) => switch (value) {
    "AzureDisk" => .valueAzureDisk,
    "AzureFileShareSMB" => .valueAzureFileShareSMB,
    _ => throw ArgumentError('Unknown AKSVolumeTypes value: $value'),
  };
}
