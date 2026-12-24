// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_rule_auth_response.dart';

/// Azure Spring Apps App Instance Azure Queue based scaling rule.
class const QueueScaleRuleResponse({
  /// Authentication secrets for the queue scale rule.
  final pulumi.Input<List<ScaleRuleAuthResponse>?>? auth,

  /// Queue length.
  final pulumi.Input<int?>? queueLength,

  /// Queue name.
  final pulumi.Input<String?>? queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'queueLength': ?queueLength,
      'queueName': ?queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalInput(
        map['auth'],
        (value) =>
            pulumi.decodeObjectList(value, ScaleRuleAuthResponse.fromMap),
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
