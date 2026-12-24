// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_droplet_get_droplet_args_doc}
/// Arguments for getDroplet.
/// {@endtemplate}
/// {@macro pulumi_index_get_droplet_get_droplet_args_doc}
class const GetDropletArgs({
  /// A boolean value specifying whether or not to search GPU Droplets
  final pulumi.Input<bool?>? gpu,

  /// The ID of the Droplet
  final pulumi.Input<int?>? id,

  /// The name of the Droplet.
  final pulumi.Input<String?>? name,

  /// A tag applied to the Droplet.
  ///
  /// To include GPU Droplets when searching by name, use:
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpu': ?gpu,
      'id': ?id,
      'name': ?name,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpu: pulumi.decodeOptionalInput(map['gpu'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
