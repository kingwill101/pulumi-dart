// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_agent_blocking_rules_result_configuration.dart';

class const GetUserAgentBlockingRulesResult({
  /// The configuration object for the current rule.
  required final pulumi.Input<GetUserAgentBlockingRulesResultConfiguration>
  configuration,

  /// An informative summary of the rule.
  required final pulumi.Input<String> description,

  /// The unique identifier of the User Agent Blocking rule.
  required final pulumi.Input<String> id,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "js*challenge", "managed*challenge".
  required final pulumi.Input<String> mode,

  /// When true, indicates that the rule is currently paused.
  required final pulumi.Input<bool> paused,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            GetUserAgentBlockingRulesResultConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'description': description,
      'id': id,
      'mode': mode,
      'paused': paused,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        GetUserAgentBlockingRulesResultConfiguration.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
    );
  }
}
