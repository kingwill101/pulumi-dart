// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkConnectionMonitorTestConfigurationIcmpConfiguration({
  /// Should path evaluation with trace route be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? traceRouteEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'traceRouteEnabled': ?traceRouteEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      traceRouteEnabled: pulumi.decodeOptionalInput(
        map['traceRouteEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
