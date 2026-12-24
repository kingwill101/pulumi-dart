import 'package:pulumi/pulumi.dart' as pulumi;

/// ILB route behavior when ILB is deemed unhealthy based on user specified threshold on the Backend Service of the internal load balancing.
enum RouteIlbRouteBehaviorOnUnhealthy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  doNotWithdrawRouteIfIlbUnhealthy("DO_NOT_WITHDRAW_ROUTE_IF_ILB_UNHEALTHY"),
  withdrawRouteIfIlbUnhealthy("WITHDRAW_ROUTE_IF_ILB_UNHEALTHY");

  static RouteIlbRouteBehaviorOnUnhealthy fromValue(String value) =>
      switch (value) {
        "DO_NOT_WITHDRAW_ROUTE_IF_ILB_UNHEALTHY" =>
          .doNotWithdrawRouteIfIlbUnhealthy,
        "WITHDRAW_ROUTE_IF_ILB_UNHEALTHY" => .withdrawRouteIfIlbUnhealthy,
        _ => throw ArgumentError(
          'Unknown RouteIlbRouteBehaviorOnUnhealthy value: $value',
        ),
      };
}
