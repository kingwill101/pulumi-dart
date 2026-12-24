// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_rule_configuration.dart';
import 'access_rule_scope.dart';

/// Input properties used for looking up and filtering AccessRule resources.
class const AccessRuleState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The available actions that a rule can apply to a matched request.
  final pulumi.Input<List<String>?>? allowedModes,

  /// The rule configuration.
  final pulumi.Input<AccessRuleConfiguration?>? configuration,

  /// The timestamp of when the rule was created.
  final pulumi.Input<String?>? createdOn,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  final pulumi.Input<String?>? mode,

  /// The timestamp of when the rule was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// An informative summary of the rule, typically used as a reminder or explanation.
  final pulumi.Input<String?>? notes,

  /// All zones owned by the user will have the rule applied.
  final pulumi.Input<AccessRuleScope?>? scope,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedModes': ?allowedModes,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            AccessRuleConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'mode': ?mode,
      'modifiedOn': ?modifiedOn,
      'notes': ?notes,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            AccessRuleScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowedModes: pulumi.decodeOptionalInput(
        map['allowedModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        AccessRuleConfiguration.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        AccessRuleScope.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
