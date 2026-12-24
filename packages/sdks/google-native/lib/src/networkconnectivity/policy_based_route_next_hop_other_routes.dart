import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Other routes that will be referenced to determine the next hop of the packet.
enum PolicyBasedRouteNextHopOtherRoutes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  otherRoutesUnspecified("OTHER_ROUTES_UNSPECIFIED"),
  defaultRouting("DEFAULT_ROUTING");

  static PolicyBasedRouteNextHopOtherRoutes fromValue(String value) =>
      switch (value) {
        "OTHER_ROUTES_UNSPECIFIED" => .otherRoutesUnspecified,
        "DEFAULT_ROUTING" => .defaultRouting,
        _ => throw ArgumentError(
          'Unknown PolicyBasedRouteNextHopOtherRoutes value: $value',
        ),
      };
}
