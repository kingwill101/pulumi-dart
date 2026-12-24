// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_rule_auth_response.dart';

/// Container App container Azure Queue based scaling rule.
class const QueueScaleRuleResponse({
  /// Storage account name. required if using managed identity to authenticate
  final pulumi.Input<String?>? accountName,

  /// Authentication secrets for the queue scale rule.
  final pulumi.Input<List<ScaleRuleAuthResponse>?>? auth,

  /// The resource ID of a user-assigned managed identity that is assigned to the Container App, or 'system' for system-assigned identity.
  final pulumi.Input<String?>? identity,

  /// Queue length.
  final pulumi.Input<int?>? queueLength,

  /// Queue name.
  final pulumi.Input<String?>? queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleRuleAuthResponse>,
            List<Map<String, dynamic>>
          >(
            auth,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleRuleAuthResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity': ?identity,
      'queueLength': ?queueLength,
      'queueName': ?queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      auth: pulumi.decodeOptionalInput(
        map['auth'],
        (value) =>
            pulumi.decodeObjectList(value, ScaleRuleAuthResponse.fromMap),
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      queueLength: pulumi.decodeOptionalInput(
        map['queueLength'],
        pulumi.decodeInt,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
    );
  }
}
