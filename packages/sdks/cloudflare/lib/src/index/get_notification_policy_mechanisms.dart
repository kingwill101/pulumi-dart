// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_notification_policy_mechanisms_email.dart';
import 'get_notification_policy_mechanisms_pagerduty.dart';
import 'get_notification_policy_mechanisms_webhook.dart';

class const GetNotificationPolicyMechanisms({
  required final pulumi.Input<List<GetNotificationPolicyMechanismsEmail>>
  emails,
  required final pulumi.Input<List<GetNotificationPolicyMechanismsPagerduty>>
  pagerduties,
  required final pulumi.Input<List<GetNotificationPolicyMechanismsWebhook>>
  webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails':
          pulumi.Input.mapInputValue<
            List<GetNotificationPolicyMechanismsEmail>,
            List<Map<String, dynamic>>
          >(
            emails,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationPolicyMechanismsEmail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pagerduties':
          pulumi.Input.mapInputValue<
            List<GetNotificationPolicyMechanismsPagerduty>,
            List<Map<String, dynamic>>
          >(
            pagerduties,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationPolicyMechanismsPagerduty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhooks':
          pulumi.Input.mapInputValue<
            List<GetNotificationPolicyMechanismsWebhook>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationPolicyMechanismsWebhook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeInput(
        map['emails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationPolicyMechanismsEmail.fromMap,
        ),
      ),
      pagerduties: pulumi.decodeInput(
        map['pagerduties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationPolicyMechanismsPagerduty.fromMap,
        ),
      ),
      webhooks: pulumi.decodeInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationPolicyMechanismsWebhook.fromMap,
        ),
      ),
    );
  }
}
