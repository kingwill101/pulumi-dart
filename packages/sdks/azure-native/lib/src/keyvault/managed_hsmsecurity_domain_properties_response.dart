// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The security domain properties of the managed hsm.
class const ManagedHSMSecurityDomainPropertiesResponse({
  /// Activation Status
  required final pulumi.Input<String> activationStatus,

  /// Activation Status Message.
  required final pulumi.Input<String> activationStatusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationStatus': activationStatus,
      'activationStatusMessage': activationStatusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationStatus: pulumi.decodeInput(
        map['activationStatus'],
        pulumi.decodeString,
      ),
      activationStatusMessage: pulumi.decodeInput(
        map['activationStatusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
