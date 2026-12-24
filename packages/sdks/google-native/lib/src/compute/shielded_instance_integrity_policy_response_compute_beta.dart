// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy describes the baseline against which Instance boot integrity is measured.
class const ShieldedInstanceIntegrityPolicyResponseComputeBeta({
  /// Updates the integrity policy baseline using the measurements from the VM instance's most recent boot.
  required final pulumi.Input<bool> updateAutoLearnPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'updateAutoLearnPolicy': updateAutoLearnPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateAutoLearnPolicy: pulumi.decodeInput(
        map['updateAutoLearnPolicy'],
        pulumi.decodeBool,
      ),
    );
  }
}
