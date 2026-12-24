// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_network_attachment_get_network_attachment_args_doc}
/// Arguments for getNetworkAttachment.
/// {@endtemplate}
/// {@macro pulumi_compute_get_network_attachment_get_network_attachment_args_doc}
class const GetNetworkAttachmentArgs({
  /// The name of the network attachment to retrieve.
  /// The name must be unique within the region.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region in which the network attachment resides.
  /// For example, `europe-west1`.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
