// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_target_information.dart';

/// Option B configuration.
class const L3OptionBProperties({
  /// RouteTargets to be applied. This is used for the backward compatibility.
  final pulumi.Input<List<String>?>? exportRouteTargets,

  /// RouteTargets to be applied. This is used for the backward compatibility.
  final pulumi.Input<List<String>?>? importRouteTargets,

  /// RouteTargets to be applied.
  final pulumi.Input<RouteTargetInformation?>? routeTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportRouteTargets': ?exportRouteTargets,
      'importRouteTargets': ?importRouteTargets,
      'routeTargets':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTargetInformation,
            Map<String, dynamic>
          >(routeTargets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportRouteTargets: pulumi.decodeOptionalInput(
        map['exportRouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importRouteTargets: pulumi.decodeOptionalInput(
        map['importRouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeTargets: pulumi.decodeOptionalObjectInput(
        map['routeTargets'],
        RouteTargetInformation.fromMap,
      ),
    );
  }
}
