// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An access config attached to the TPU worker.
class const AccessConfigResponseTpuV2alpha1({
  /// An external IP address associated with the TPU worker.
  required final pulumi.Input<String> externalIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalIp': externalIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIp: pulumi.decodeInput(map['externalIp'], pulumi.decodeString),
    );
  }
}
