// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceNotification({
  /// A list of additional email addresses to notify when there are alerts in the managed domain.
  required final pulumi.Input<List<String>> additionalRecipients,

  /// Whethermembers of the _AAD DC Administrators_ group are notified when there are alerts in the managed domain.
  required final pulumi.Input<bool> notifyDcAdmins,

  /// Whether all Global Administrators are notified when there are alerts in the managed domain.
  required final pulumi.Input<bool> notifyGlobalAdmins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalRecipients': additionalRecipients,
      'notifyDcAdmins': notifyDcAdmins,
      'notifyGlobalAdmins': notifyGlobalAdmins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalRecipients: pulumi.decodeInput(
        map['additionalRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notifyDcAdmins: pulumi.decodeInput(
        map['notifyDcAdmins'],
        pulumi.decodeBool,
      ),
      notifyGlobalAdmins: pulumi.decodeInput(
        map['notifyGlobalAdmins'],
        pulumi.decodeBool,
      ),
    );
  }
}
