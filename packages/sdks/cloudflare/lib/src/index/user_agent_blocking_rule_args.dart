// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_agent_blocking_rule_configuration.dart';

/// {@template pulumi_index_user_agent_blocking_rule_user_agent_blocking_rule_args_doc}
/// The set of arguments for UserAgentBlockingRule.
/// {@endtemplate}
/// {@macro pulumi_index_user_agent_blocking_rule_user_agent_blocking_rule_args_doc}
class const UserAgentBlockingRuleArgs({
  required final pulumi.Input<UserAgentBlockingRuleConfiguration> configuration,

  /// An informative summary of the rule. This value is sanitized and any tags will be removed.
  final pulumi.Input<String?>? description,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  required final pulumi.Input<String> mode,

  /// When true, indicates that the rule is currently paused.
  final pulumi.Input<bool?>? paused,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            UserAgentBlockingRuleConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'description': ?description,
      'mode': mode,
      'paused': ?paused,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        UserAgentBlockingRuleConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
