// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNotifications({
  /// A list of additional email addresses to notify when there are alerts in the managed domain.
  final pulumi.Input<List<String>?>? additionalRecipients,

  /// Whether to notify members of the _AAD DC Administrators_ group when there are alerts in the managed domain.
  final pulumi.Input<bool?>? notifyDcAdmins,

  /// Whether to notify all Global Administrators when there are alerts in the managed domain.
  final pulumi.Input<bool?>? notifyGlobalAdmins,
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
        pulumi.decodeBool,
      ),
      notifyGlobalAdmins: pulumi.decodeOptionalInput(
        map['notifyGlobalAdmins'],
        pulumi.decodeBool,
      ),
    );
  }
}
