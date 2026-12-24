// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AS2 agreement error settings.
class const AS2ErrorSettingsResponse({
  /// The value indicating whether to resend message If MDN is not received.
  required final pulumi.Input<bool> resendIfMDNNotReceived,

  /// The value indicating whether to suspend duplicate message.
  required final pulumi.Input<bool> suspendDuplicateMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resendIfMDNNotReceived': resendIfMDNNotReceived,
      'suspendDuplicateMessage': suspendDuplicateMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resendIfMDNNotReceived: pulumi.decodeInput(
        map['resendIfMDNNotReceived'],
        pulumi.decodeBool,
      ),
      suspendDuplicateMessage: pulumi.decodeInput(
        map['suspendDuplicateMessage'],
        pulumi.decodeBool,
      ),
    );
  }
}
