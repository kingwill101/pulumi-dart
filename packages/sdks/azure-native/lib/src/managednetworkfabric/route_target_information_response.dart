// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Route Target Configuration.
class const RouteTargetInformationResponse({
  /// Route Targets to be applied for outgoing routes into CE.
  final pulumi.Input<List<String>?>? exportIpv4RouteTargets,

  /// Route Targets to be applied for outgoing routes from CE.
  final pulumi.Input<List<String>?>? exportIpv6RouteTargets,

  /// Route Targets to be applied for incoming routes into CE.
  final pulumi.Input<List<String>?>? importIpv4RouteTargets,

  /// Route Targets to be applied for incoming routes from CE.
  final pulumi.Input<List<String>?>? importIpv6RouteTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportIpv4RouteTargets': ?exportIpv4RouteTargets,
      'exportIpv6RouteTargets': ?exportIpv6RouteTargets,
      'importIpv4RouteTargets': ?importIpv4RouteTargets,
      'importIpv6RouteTargets': ?importIpv6RouteTargets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportIpv4RouteTargets: pulumi.decodeOptionalInput(
        map['exportIpv4RouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exportIpv6RouteTargets: pulumi.decodeOptionalInput(
        map['exportIpv6RouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importIpv4RouteTargets: pulumi.decodeOptionalInput(
        map['importIpv4RouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importIpv6RouteTargets: pulumi.decodeOptionalInput(
        map['importIpv6RouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
