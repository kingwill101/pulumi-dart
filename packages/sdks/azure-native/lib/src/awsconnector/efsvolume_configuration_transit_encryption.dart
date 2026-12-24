import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether to use encryption for Amazon EFS data in transit between the Amazon ECS host and the Amazon EFS server. Transit encryption must be turned on if Amazon EFS IAM authorization is used. If this parameter is omitted, the default value of ``DISABLED`` is used. For more information, see [Encrypting data in transit](https://docs.aws.amazon.com/efs/latest/ug/encryption-in-transit.html) in the *Amazon Elastic File System User Guide*.
enum EFSVolumeConfigurationTransitEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static EFSVolumeConfigurationTransitEncryption fromValue(String value) =>
      switch (value) {
        "DISABLED" => .dISABLED,
        "ENABLED" => .eNABLED,
        _ => throw ArgumentError(
          'Unknown EFSVolumeConfigurationTransitEncryption value: $value',
        ),
      };
}
