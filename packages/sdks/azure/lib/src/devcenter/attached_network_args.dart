// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_attached_network_attached_network_args_doc}
/// The set of arguments for AttachedNetwork.
/// {@endtemplate}
/// {@macro pulumi_devcenter_attached_network_attached_network_args_doc}
class const AttachedNetworkArgs({
  /// The ID of the associated Dev Center. Changing this forces a new resource to be created.
  required final pulumi.Input<String> devCenterId,

  /// Specifies the name of this Dev Center Attached Network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Dev Center Network Connection you want to attach. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': devCenterId,
      'name': ?name,
      'networkConnectionId': networkConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeInput(map['devCenterId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConnectionId: pulumi.decodeInput(
        map['networkConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
