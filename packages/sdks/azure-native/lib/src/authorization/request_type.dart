import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the role assignment schedule request. Eg: SelfActivate, AdminAssign etc
enum RequestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAdminAssign("AdminAssign"),
  valueAdminRemove("AdminRemove"),
  valueAdminUpdate("AdminUpdate"),
  valueAdminExtend("AdminExtend"),
  valueAdminRenew("AdminRenew"),
  valueSelfActivate("SelfActivate"),
  valueSelfDeactivate("SelfDeactivate"),
  valueSelfExtend("SelfExtend"),
  valueSelfRenew("SelfRenew");

  static RequestType fromValue(String value) => switch (value) {
    "AdminAssign" => .valueAdminAssign,
    "AdminRemove" => .valueAdminRemove,
    "AdminUpdate" => .valueAdminUpdate,
    "AdminExtend" => .valueAdminExtend,
    "AdminRenew" => .valueAdminRenew,
    "SelfActivate" => .valueSelfActivate,
    "SelfDeactivate" => .valueSelfDeactivate,
    "SelfExtend" => .valueSelfExtend,
    "SelfRenew" => .valueSelfRenew,
    _ => throw ArgumentError('Unknown RequestType value: $value'),
  };
}
