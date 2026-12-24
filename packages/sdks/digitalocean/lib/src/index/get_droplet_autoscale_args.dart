// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_droplet_autoscale_get_droplet_autoscale_args_doc}
/// Arguments for getDropletAutoscale.
/// {@endtemplate}
/// {@macro pulumi_index_get_droplet_autoscale_get_droplet_autoscale_args_doc}
class const GetDropletAutoscaleArgs({
  /// The ID of Droplet Autoscale pool.
  final pulumi.Input<String?>? id,

  /// The name of Droplet Autoscale pool.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
