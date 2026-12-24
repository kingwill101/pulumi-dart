import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of route this is:
/// DEFAULT - By default, every app has routes to the local address ranges specified by RFC1918
/// INHERITED - Routes inherited from the real Virtual Network routes
/// STATIC - Static route set on the app only
///
/// These values will be used for syncing an app's routes with those from a Virtual Network.
enum RouteType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEFAULT("DEFAULT"),
  iNHERITED("INHERITED"),
  sTATIC("STATIC");

  static RouteType fromValue(String value) => switch (value) {
    "DEFAULT" => .dEFAULT,
    "INHERITED" => .iNHERITED,
    "STATIC" => .sTATIC,
    _ => throw ArgumentError('Unknown RouteType value: $value'),
  };
}
