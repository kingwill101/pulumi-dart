// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a Compute Engine instance.
class const InstanceReferenceResponseDataprocV1beta2({
  /// The unique identifier of the Compute Engine instance.
  required final pulumi.Input<String> instanceId,

  /// The user-friendly name of the Compute Engine instance.
  required final pulumi.Input<String> instanceName,

  /// The public key used for sharing data with this instance.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'instanceName': instanceName,
      'publicKey': publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
