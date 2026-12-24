// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appmesh_get_route_get_route_args_doc}
/// Arguments for getRoute.
/// {@endtemplate}
/// {@macro pulumi_appmesh_get_route_get_route_args_doc}
class const GetRouteArgs({
  /// Name of the service mesh in which the virtual router exists.
  required final pulumi.Input<String> meshName,

  /// AWS account ID of the service mesh's owner.
  final pulumi.Input<String?>? meshOwner,

  /// Name of the route.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the virtual router in which the route exists.
  required final pulumi.Input<String> virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meshName': meshName,
      'meshOwner': ?meshOwner,
      'name': name,
      'region': ?region,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
