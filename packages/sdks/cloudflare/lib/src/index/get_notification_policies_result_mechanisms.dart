// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_notification_policies_result_mechanisms_email.dart';
import 'get_notification_policies_result_mechanisms_pagerduty.dart';
import 'get_notification_policies_result_mechanisms_webhook.dart';

class const GetNotificationPoliciesResultMechanisms({
  required final pulumi.Input<
    List<GetNotificationPoliciesResultMechanismsEmail>
  >
  emails,
  required final pulumi.Input<
    List<GetNotificationPoliciesResultMechanismsPagerduty>
  >
  pagerduties,
  required final pulumi.Input<
    List<GetNotificationPoliciesResultMechanismsWebhook>
  >
  webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails':
          pulumi.Input.mapInputValue<
            List<GetNotificationPoliciesResultMechanismsEmail>,
            List<Map<String, dynamic>>
          >(
            emails,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationPoliciesResultMechanismsEmail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pagerduties':
          pulumi.Input.mapInputValue<
            List<GetNotificationPoliciesResultMechanismsPagerduty>,
            List<Map<String, dynamic>>
          >(
            pagerduties,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationPoliciesResultMechanismsPagerduty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhooks':
          pulumi.Input.mapInputValue<
            List<GetNotificationPoliciesResultMechanismsWebhook>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationPoliciesResultMechanismsWebhook,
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
          GetNotificationPoliciesResultMechanismsEmail.fromMap,
        ),
      ),
      pagerduties: pulumi.decodeInput(
        map['pagerduties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationPoliciesResultMechanismsPagerduty.fromMap,
        ),
      ),
      webhooks: pulumi.decodeInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationPoliciesResultMechanismsWebhook.fromMap,
        ),
      ),
    );
  }
}
