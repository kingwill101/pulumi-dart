import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Private connection type.
enum PrivateConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  privateServiceAccess("PRIVATE_SERVICE_ACCESS"),
  netappCloudVolumes("NETAPP_CLOUD_VOLUMES"),
  dellPowerscale("DELL_POWERSCALE"),
  thirdPartyService("THIRD_PARTY_SERVICE");

  static PrivateConnectionType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "PRIVATE_SERVICE_ACCESS" => .privateServiceAccess,
    "NETAPP_CLOUD_VOLUMES" => .netappCloudVolumes,
    "DELL_POWERSCALE" => .dellPowerscale,
    "THIRD_PARTY_SERVICE" => .thirdPartyService,
    _ => throw ArgumentError('Unknown PrivateConnectionType value: $value'),
  };
}
