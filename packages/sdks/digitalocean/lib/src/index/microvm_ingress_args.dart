// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_microvm_ingress_microvm_ingress_args_doc}
/// The set of arguments for MicrovmIngress.
/// {@endtemplate}
/// {@macro pulumi_index_microvm_ingress_microvm_ingress_args_doc}
class const MicrovmIngressArgs({
  /// The ID of the MicroVM to add the URL to. Changing this forces a new URL.
  required final pulumi.Input<String> microvmId,

  /// The guest port the URL routes to. Must be one of the MicroVM's `ports`. Defaults to the MicroVM's `httpPort` when omitted. Changing this forces a new URL.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'microvmId': microvmId, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microvmId: pulumi.decodeInput(map['microvmId'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
