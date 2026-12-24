// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcEncryptionControlResourceExclusionsEgressOnlyInternetGateway({
  /// Encryption enforcement state for peered VPCs.
  required final pulumi.Input<String> state,

  /// Message providing additional information about the encryption enforcement state.
  required final pulumi.Input<String> stateMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': state, 'stateMessage': stateMessage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
