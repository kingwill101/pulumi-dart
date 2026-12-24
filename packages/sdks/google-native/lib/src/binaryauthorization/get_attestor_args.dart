// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_binaryauthorization_v1_get_attestor_args_doc}
/// Arguments for getAttestor.
/// {@endtemplate}
/// {@macro pulumi_binaryauthorization_v1_get_attestor_args_doc}
class const GetAttestorArgs({
  required final pulumi.Input<String> attestorId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attestorId': attestorId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestorId: pulumi.decodeInput(map['attestorId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
