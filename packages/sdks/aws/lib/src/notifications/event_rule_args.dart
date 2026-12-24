// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notifications_event_rule_event_rule_args_doc}
/// The set of arguments for EventRule.
/// {@endtemplate}
/// {@macro pulumi_notifications_event_rule_event_rule_args_doc}
class const EventRuleArgs({
  /// JSON string defining the event pattern to match. Maximum length is 4096 characters.
  final pulumi.Input<String?>? eventPattern,

  /// Type of event to match. Must be between 1 and 128 characters, and match the pattern `([a-zA-Z0-9 \-\(\)])+`.
  required final pulumi.Input<String> eventType,

  /// ARN of the notification configuration to associate with this event rule. Must match the pattern `arn:aws:notifications::[0-9]{12}:configuration/[a-z0-9]{27}`.
  required final pulumi.Input<String> notificationConfigurationArn,

  /// Set of AWS regions where the event rule will be applied. Each region must be between 2 and 25 characters, and match the pattern `([a-z]{1,2})-([a-z]{1,15}-)+([0-9])`.
  required final pulumi.Input<List<String>> regions,

  /// Source of the event. Must be between 1 and 36 characters, and match the pattern `aws.([a-z0-9\-])+`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventPattern': ?eventPattern,
      'eventType': eventType,
      'notificationConfigurationArn': notificationConfigurationArn,
      'regions': regions,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventPattern: pulumi.decodeOptionalInput(
        map['eventPattern'],
        pulumi.decodeString,
      ),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      notificationConfigurationArn: pulumi.decodeInput(
        map['notificationConfigurationArn'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
