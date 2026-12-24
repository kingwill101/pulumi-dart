// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ExpressRoutePortAuthorization resources.
class const ExpressRoutePortAuthorizationState({
  /// The Authorization Key.
  final pulumi.Input<String?>? authorizationKey,

  /// The authorization use status.
  final pulumi.Input<String?>? authorizationUseStatus,

  /// The name of the Express Route Port in which to create the Authorization. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? expressRoutePortName,

  /// The name of the ExpressRoute Port. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the ExpressRoute Port. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'authorizationUseStatus': ?authorizationUseStatus,
      'expressRoutePortName': ?expressRoutePortName,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      authorizationUseStatus: pulumi.decodeOptionalInput(
        map['authorizationUseStatus'],
        pulumi.decodeString,
      ),
      expressRoutePortName: pulumi.decodeOptionalInput(
        map['expressRoutePortName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
