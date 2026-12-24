// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy.dart';
import 'webhook.dart';

/// AuditSinkSpec holds the spec for the audit sink
class const AuditSinkSpec({
  /// Policy defines the policy for selecting which events should be sent to the webhook required
  required final pulumi.Input<Policy> policy,

  /// Webhook to send events required
  required final pulumi.Input<Webhook> webhook,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': pulumi.Input.mapInputValue<Policy, Map<String, dynamic>>(
        policy,
        (value) => value.toMap(),
      ),
      'webhook': pulumi.Input.mapInputValue<Webhook, Map<String, dynamic>>(
        webhook,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeObjectInput(map['policy'], Policy.fromMap),
      webhook: pulumi.decodeObjectInput(map['webhook'], Webhook.fromMap),
    );
  }
}
