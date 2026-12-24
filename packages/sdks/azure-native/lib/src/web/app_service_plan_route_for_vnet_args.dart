// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_app_service_plan_route_for_vnet_args_doc}
/// The set of arguments for AppServicePlanRouteForVnet.
/// {@endtemplate}
/// {@macro pulumi_web_app_service_plan_route_for_vnet_args_doc}
class const AppServicePlanRouteForVnetArgs({
  /// The ending address for this route. If the start address is specified in CIDR notation, this must be omitted.
  final pulumi.Input<String?>? endAddress,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the App Service plan.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Virtual Network route.
  final pulumi.Input<String?>? routeName,

  /// The type of route this is:
  /// DEFAULT - By default, every app has routes to the local address ranges specified by RFC1918
  /// INHERITED - Routes inherited from the real Virtual Network routes
  /// STATIC - Static route set on the app only
  ///
  /// These values will be used for syncing an app's routes with those from a Virtual Network.
  final pulumi.Input<dynamic>? routeType,

  /// The starting address for this route. This may also include a CIDR notation, in which case the end address must not be specified.
  final pulumi.Input<String?>? startAddress,

  /// Name of the Virtual Network.
  required final pulumi.Input<String> vnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endAddress': ?endAddress,
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'routeName': ?routeName,
      'routeType': ?routeType,
      'startAddress': ?startAddress,
      'vnetName': vnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endAddress: pulumi.decodeOptionalInput(
        map['endAddress'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
      routeType: pulumi.decodeOptionalInput(map['routeType'], (value) => value),
      startAddress: pulumi.decodeOptionalInput(
        map['startAddress'],
        pulumi.decodeString,
      ),
      vnetName: pulumi.decodeInput(map['vnetName'], pulumi.decodeString),
    );
  }
}
