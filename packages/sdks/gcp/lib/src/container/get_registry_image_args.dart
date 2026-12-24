// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_container_get_registry_image_get_registry_image_args_doc}
/// Arguments for getRegistryImage.
/// {@endtemplate}
/// {@macro pulumi_container_get_registry_image_get_registry_image_args_doc}
class const GetRegistryImageArgs({
  /// The image digest to fetch, if any.
  final pulumi.Input<String?>? digest,

  /// The image name.
  required final pulumi.Input<String> name,

  /// The project ID that this image is attached to.  If not provider, provider project will be used instead.
  final pulumi.Input<String?>? project,

  /// The GCR region to use.  As of this writing, one of `asia`, `eu`, and `us`.  See [the documentation](https://cloud.google.com/container-registry/docs/pushing-and-pulling) for additional information.
  final pulumi.Input<String?>? region,

  /// The tag to fetch, if any.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': ?digest,
      'name': name,
      'project': ?project,
      'region': ?region,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
