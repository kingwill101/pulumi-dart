// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_authorization_args_doc}
/// The set of arguments for Authorization.
/// {@endtemplate}
/// {@macro pulumi_avs_authorization_args_doc}
class const AuthorizationArgs({
  /// Name of the ExpressRoute Circuit Authorization
  final pulumi.Input<String?>? authorizationName,

  /// The ID of the ExpressRoute Circuit
  final pulumi.Input<String?>? expressRouteId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationName': ?authorizationName,
      'expressRouteId': ?expressRouteId,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationName: pulumi.decodeOptionalInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      expressRouteId: pulumi.decodeOptionalInput(
        map['expressRouteId'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
