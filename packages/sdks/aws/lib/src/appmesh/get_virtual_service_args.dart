// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appmesh_get_virtual_service_get_virtual_service_args_doc}
/// Arguments for getVirtualService.
/// {@endtemplate}
/// {@macro pulumi_appmesh_get_virtual_service_get_virtual_service_args_doc}
class const GetVirtualServiceArgs({
  /// Name of the service mesh in which the virtual service exists.
  required final pulumi.Input<String> meshName,

  /// AWS account ID of the service mesh's owner.
  final pulumi.Input<String?>? meshOwner,

  /// Name of the virtual service.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meshName': meshName,
      'meshOwner': ?meshOwner,
      'name': name,
      'region': ?region,
      'tags': ?tags,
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
    );
  }
}
