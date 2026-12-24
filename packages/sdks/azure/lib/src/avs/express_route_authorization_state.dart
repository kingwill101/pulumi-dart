// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ExpressRouteAuthorization resources.
class const ExpressRouteAuthorizationState({
  /// The ID of the Azure VMware Solution ExpressRoute Circuit Authorization.
  final pulumi.Input<String?>? expressRouteAuthorizationId,

  /// The key of the Azure VMware Solution ExpressRoute Circuit Authorization.
  final pulumi.Input<String?>? expressRouteAuthorizationKey,

  /// The name which should be used for this Azure VMware Solution ExpressRoute Circuit Authorization. Changing this forces a new Azure VMware Solution ExpressRoute Circuit Authorization to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Azure VMware Solution Private Cloud in which to create this Azure VMware Solution ExpressRoute Circuit Authorization. Changing this forces a new Azure VMware Solution ExpressRoute Circuit Authorization to be created.
  final pulumi.Input<String?>? privateCloudId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteAuthorizationId': ?expressRouteAuthorizationId,
      'expressRouteAuthorizationKey': ?expressRouteAuthorizationKey,
      'name': ?name,
      'privateCloudId': ?privateCloudId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteAuthorizationId: pulumi.decodeOptionalInput(
        map['expressRouteAuthorizationId'],
        pulumi.decodeString,
      ),
      expressRouteAuthorizationKey: pulumi.decodeOptionalInput(
        map['expressRouteAuthorizationKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateCloudId: pulumi.decodeOptionalInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
    );
  }
}
