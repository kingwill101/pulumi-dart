import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether to use the Amazon ECS task role defined in a task definition when mounting the Amazon EFS file system. If it is turned on, transit encryption must be turned on in the ``EFSVolumeConfiguration``. If this parameter is omitted, the default value of ``DISABLED`` is used. For more information, see [Using Amazon EFS access points](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/efs-volumes.html#efs-volume-accesspoints) in the *Amazon Elastic Container Service Developer Guide*.
enum AuthorizationConfigIAM(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static AuthorizationConfigIAM fromValue(String value) => switch (value) {
    "DISABLED" => .dISABLED,
    "ENABLED" => .eNABLED,
    _ => throw ArgumentError('Unknown AuthorizationConfigIAM value: $value'),
  };
}
