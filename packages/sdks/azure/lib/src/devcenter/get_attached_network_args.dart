// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_attached_network_get_attached_network_args_doc}
/// Arguments for getAttachedNetwork.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_attached_network_get_attached_network_args_doc}
class const GetAttachedNetworkArgs({
  /// The ID of the associated Dev Center.
  required final pulumi.Input<String> devCenterId,

  /// The name of this Dev Center Attached Network.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'devCenterId': devCenterId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeInput(map['devCenterId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
