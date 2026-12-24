import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the task's elastic network interface receives a public IP address. The default value is ``DISABLED``.
enum AwsVpcConfigurationAssignPublicIp(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static AwsVpcConfigurationAssignPublicIp fromValue(String value) =>
      switch (value) {
        "DISABLED" => .dISABLED,
        "ENABLED" => .eNABLED,
        _ => throw ArgumentError(
          'Unknown AwsVpcConfigurationAssignPublicIp value: $value',
        ),
      };
}
