// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_rule_auth_response.dart';

/// Scaling rule.
class const JobScaleRuleResponse({
  /// Authentication secrets for the scale rule.
  final pulumi.Input<List<ScaleRuleAuthResponse>?>? auth,

  /// The resource ID of a user-assigned managed identity that is assigned to the job, or 'system' for system-assigned identity.
  final pulumi.Input<String?>? identity,

  /// Metadata properties to describe the scale rule.
  final pulumi.Input<dynamic>? metadata,

  /// Scale Rule Name
  final pulumi.Input<String?>? name,

  /// Type of the scale rule
  /// eg: azure-servicebus, redis etc.
  final pulumi.Input<String?>? type,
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
      'identity': ?identity,
      'metadata': ?metadata,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalInput(
        map['auth'],
        (value) =>
            pulumi.decodeObjectList(value, ScaleRuleAuthResponse.fromMap),
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
