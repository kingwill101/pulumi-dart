// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsp_access_rule_response.dart';

/// Information about profile
class const ProfileResponse({
  /// List of Access Rules
  final pulumi.Input<List<NspAccessRuleResponse>?>? accessRules,

  /// Current access rules version
  final pulumi.Input<double?>? accessRulesVersion,

  /// Current diagnostic settings version
  final pulumi.Input<double?>? diagnosticSettingsVersion,

  /// List of log categories
  required final pulumi.Input<List<String>> enabledLogCategories,

  /// Name of the profile
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NspAccessRuleResponse>,
            List<Map<String, dynamic>>
          >(
            accessRules,
            (value) =>
                pulumi.Input.encodeList<
                  NspAccessRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'accessRulesVersion': ?accessRulesVersion,
      'diagnosticSettingsVersion': ?diagnosticSettingsVersion,
      'enabledLogCategories': enabledLogCategories,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRules: pulumi.decodeOptionalInput(
        map['accessRules'],
        (value) =>
            pulumi.decodeObjectList(value, NspAccessRuleResponse.fromMap),
      ),
      accessRulesVersion: pulumi.decodeOptionalInput(
        map['accessRulesVersion'],
        pulumi.decodeNumber,
      ),
      diagnosticSettingsVersion: pulumi.decodeOptionalInput(
        map['diagnosticSettingsVersion'],
        pulumi.decodeNumber,
      ),
      enabledLogCategories: pulumi.decodeInput(
        map['enabledLogCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
