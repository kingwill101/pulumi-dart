// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec.dart';

/// {@template pulumi_appmesh_route_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_appmesh_route_route_args_doc}
class const RouteArgs({
  /// Name of the service mesh in which to create the route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> meshName,

  /// AWS account ID of the service mesh's owner. Defaults to the account ID the AWS provider is currently connected to.
  final pulumi.Input<String?>? meshOwner,

  /// Name to use for the route. Must be between 1 and 255 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Route specification to apply. See `spec` Block for details.
  required final pulumi.Input<RouteSpec> spec,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the virtual router in which to create the route. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meshName': meshName,
      'meshOwner': ?meshOwner,
      'name': ?name,
      'region': ?region,
      'spec': pulumi.Input.mapInputValue<RouteSpec, Map<String, dynamic>>(
        spec,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'virtualRouterName': virtualRouterName,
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
      spec: pulumi.decodeObjectInput(map['spec'], RouteSpec.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualRouterName: pulumi.decodeInput(
        map['virtualRouterName'],
        pulumi.decodeString,
      ),
    );
  }
}
