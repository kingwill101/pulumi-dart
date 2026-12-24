// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_validation_rules_selector_exclude.dart';
import 'token_validation_rules_selector_include.dart';

class const TokenValidationRulesSelector({
  /// Ignore operations that were otherwise included by `include`.
  final pulumi.Input<List<TokenValidationRulesSelectorExclude>?>? excludes,

  /// Select all matching operations.
  final pulumi.Input<List<TokenValidationRulesSelectorInclude>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TokenValidationRulesSelectorExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  TokenValidationRulesSelectorExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TokenValidationRulesSelectorInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  TokenValidationRulesSelectorInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          TokenValidationRulesSelectorExclude.fromMap,
        ),
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          TokenValidationRulesSelectorInclude.fromMap,
        ),
      ),
    );
  }
}
