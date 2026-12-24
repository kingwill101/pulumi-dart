import 'package:pulumi/pulumi.dart' as pulumi;

/// Microsoft App Type for the bot
enum MsaAppType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userAssignedMSI("UserAssignedMSI"),
  singleTenant("SingleTenant"),
  multiTenant("MultiTenant");

  static MsaAppType fromValue(String value) => switch (value) {
    "UserAssignedMSI" => .userAssignedMSI,
    "SingleTenant" => .singleTenant,
    "MultiTenant" => .multiTenant,
    _ => throw ArgumentError('Unknown MsaAppType value: $value'),
  };
}
