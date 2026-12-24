// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec.dart';

/// {@template pulumi_appmesh_gateway_route_gateway_route_args_doc}
/// The set of arguments for GatewayRoute.
/// {@endtemplate}
/// {@macro pulumi_appmesh_gateway_route_gateway_route_args_doc}
class const GatewayRouteArgs({
  /// Name of the service mesh in which to create the gateway route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> meshName,

  /// AWS account ID of the service mesh's owner. Defaults to the account ID the AWS provider is currently connected to.
  final pulumi.Input<String?>? meshOwner,

  /// Name to use for the gateway route. Must be between 1 and 255 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Gateway route specification to apply.
  required final pulumi.Input<GatewayRouteSpec> spec,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the virtual gateway to associate the gateway route with. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> virtualGatewayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meshName': meshName,
      'meshOwner': ?meshOwner,
      'name': ?name,
      'region': ?region,
      'spec':
          pulumi.Input.mapInputValue<GatewayRouteSpec, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'virtualGatewayName': virtualGatewayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      meshName: pulumi.decodeInput(map['meshName'], pulumi.decodeString),
      meshOwner: pulumi.decodeOptionalInput(
        map['meshOwner'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spec: pulumi.decodeObjectInput(map['spec'], GatewayRouteSpec.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualGatewayName: pulumi.decodeInput(
        map['virtualGatewayName'],
        pulumi.decodeString,
      ),
    );
  }
}
