// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOntapStorageVirtualMachineLifecycleTransitionReason({
  /// Detailed message.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
