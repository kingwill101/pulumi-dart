// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_policy_mechanisms_email.dart';
import 'notification_policy_mechanisms_pagerduty.dart';
import 'notification_policy_mechanisms_webhook.dart';

class const NotificationPolicyMechanisms({
  final pulumi.Input<List<NotificationPolicyMechanismsEmail>?>? emails,
  final pulumi.Input<List<NotificationPolicyMechanismsPagerduty>?>? pagerduties,
  final pulumi.Input<List<NotificationPolicyMechanismsWebhook>?>? webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationPolicyMechanismsEmail>,
            List<Map<String, dynamic>>
          >(
            emails,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationPolicyMechanismsEmail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pagerduties':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationPolicyMechanismsPagerduty>,
            List<Map<String, dynamic>>
          >(
            pagerduties,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationPolicyMechanismsPagerduty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationPolicyMechanismsWebhook>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationPolicyMechanismsWebhook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationPolicyMechanismsEmail.fromMap,
        ),
      ),
      pagerduties: pulumi.decodeOptionalInput(
        map['pagerduties'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationPolicyMechanismsPagerduty.fromMap,
        ),
      ),
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationPolicyMechanismsWebhook.fromMap,
        ),
      ),
    );
  }
}
