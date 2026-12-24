// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_rules_result_configuration.dart';
import 'get_access_rules_result_scope.dart';

class const GetAccessRulesResult({
  /// The available actions that a rule can apply to a matched request.
  required final pulumi.Input<List<String>> allowedModes,

  /// The rule configuration.
  required final pulumi.Input<GetAccessRulesResultConfiguration> configuration,

  /// The timestamp of when the rule was created.
  required final pulumi.Input<String> createdOn,

  /// The unique identifier of the IP Access rule.
  required final pulumi.Input<String> id,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  required final pulumi.Input<String> mode,

  /// The timestamp of when the rule was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// An informative summary of the rule, typically used as a reminder or explanation.
  required final pulumi.Input<String> notes,

  /// All zones owned by the user will have the rule applied.
  required final pulumi.Input<GetAccessRulesResultScope> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedModes': allowedModes,
      'configuration':
          pulumi.Input.mapInputValue<
            GetAccessRulesResultConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'createdOn': createdOn,
      'id': id,
      'mode': mode,
      'modifiedOn': modifiedOn,
      'notes': notes,
      'scope':
          pulumi.Input.mapInputValue<
            GetAccessRulesResultScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedModes: pulumi.decodeInput(
        map['allowedModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        GetAccessRulesResultConfiguration.fromMap,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      notes: pulumi.decodeInput(map['notes'], pulumi.decodeString),
      scope: pulumi.decodeObjectInput(
        map['scope'],
        GetAccessRulesResultScope.fromMap,
      ),
    );
  }
}
