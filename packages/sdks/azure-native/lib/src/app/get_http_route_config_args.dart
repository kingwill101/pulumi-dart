// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_http_route_config_args_doc}
/// Arguments for getHttpRouteConfig.
/// {@endtemplate}
/// {@macro pulumi_app_get_http_route_config_args_doc}
class const GetHttpRouteConfigArgs({
  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Name of the Http Route Config Resource.
  required final pulumi.Input<String> httpRouteName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'httpRouteName': httpRouteName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      httpRouteName: pulumi.decodeInput(
        map['httpRouteName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
