import 'package:pulumi/pulumi.dart' as pulumi;

/// Target type of the resource provided.
enum PacketCaptureTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureVM("AzureVM"),
  valueAzureVMSS("AzureVMSS");

  static PacketCaptureTargetType fromValue(String value) => switch (value) {
    "AzureVM" => .valueAzureVM,
    "AzureVMSS" => .valueAzureVMSS,
    _ => throw ArgumentError('Unknown PacketCaptureTargetType value: $value'),
  };
}
