// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_config_properties.dart';

/// {@template pulumi_app_http_route_config_args_doc}
/// The set of arguments for HttpRouteConfig.
/// {@endtemplate}
/// {@macro pulumi_app_http_route_config_args_doc}
class const HttpRouteConfigArgs({
  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Name of the Http Route Config Resource.
  final pulumi.Input<String?>? httpRouteName,

  /// Http Route Config properties
  final pulumi.Input<HttpRouteConfigProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'httpRouteName': ?httpRouteName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteConfigProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      httpRouteName: pulumi.decodeOptionalInput(
        map['httpRouteName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HttpRouteConfigProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
