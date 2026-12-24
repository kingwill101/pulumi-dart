// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationAttachmentsConfiguration({
  /// Status information about whether file upload functionality is activated or deactivated for your end user. Valid values are `ENABLED` and `DISABLED`.
  required final pulumi.Input<String> attachmentsControlMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attachmentsControlMode': attachmentsControlMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentsControlMode: pulumi.decodeInput(
        map['attachmentsControlMode'],
        pulumi.decodeString,
      ),
    );
  }
}
