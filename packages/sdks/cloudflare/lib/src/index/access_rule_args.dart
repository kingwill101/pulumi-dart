// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_rule_configuration.dart';

/// {@template pulumi_index_access_rule_access_rule_args_doc}
/// The set of arguments for AccessRule.
/// {@endtemplate}
/// {@macro pulumi_index_access_rule_access_rule_args_doc}
class const AccessRuleArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The rule configuration.
  required final pulumi.Input<AccessRuleConfiguration> configuration,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  required final pulumi.Input<String> mode,

  /// An informative summary of the rule, typically used as a reminder or explanation.
  final pulumi.Input<String?>? notes,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'configuration':
          pulumi.Input.mapInputValue<
            AccessRuleConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'mode': mode,
      'notes': ?notes,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        AccessRuleConfiguration.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
