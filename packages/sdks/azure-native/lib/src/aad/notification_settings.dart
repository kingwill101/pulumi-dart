// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for notification
class const NotificationSettings({
  /// The list of additional recipients
  final pulumi.Input<List<String>?>? additionalRecipients,

  /// Should domain controller admins be notified
  final pulumi.Input<dynamic>? notifyDcAdmins,

  /// Should global admins be notified
  final pulumi.Input<dynamic>? notifyGlobalAdmins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalRecipients': ?additionalRecipients,
      'notifyDcAdmins': ?notifyDcAdmins,
      'notifyGlobalAdmins': ?notifyGlobalAdmins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalRecipients: pulumi.decodeOptionalInput(
        map['additionalRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notifyDcAdmins: pulumi.decodeOptionalInput(
        map['notifyDcAdmins'],
        (value) => value,
      ),
      notifyGlobalAdmins: pulumi.decodeOptionalInput(
        map['notifyGlobalAdmins'],
        (value) => value,
      ),
    );
  }
}
