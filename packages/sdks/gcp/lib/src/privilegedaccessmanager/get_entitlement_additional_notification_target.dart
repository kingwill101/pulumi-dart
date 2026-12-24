// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEntitlementAdditionalNotificationTarget({
  /// Optional. Additional email addresses to be notified when a principal(requester) is granted access.
  required final pulumi.Input<List<String>> adminEmailRecipients,

  /// Optional. Additional email address to be notified about an eligible entitlement.
  required final pulumi.Input<List<String>> requesterEmailRecipients,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEmailRecipients': adminEmailRecipients,
      'requesterEmailRecipients': requesterEmailRecipients,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEmailRecipients: pulumi.decodeInput(
        map['adminEmailRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requesterEmailRecipients: pulumi.decodeInput(
        map['requesterEmailRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
