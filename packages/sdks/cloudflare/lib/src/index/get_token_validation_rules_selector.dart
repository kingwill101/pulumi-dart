// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_rules_selector_exclude.dart';
import 'get_token_validation_rules_selector_include.dart';

class const GetTokenValidationRulesSelector({
  /// Ignore operations that were otherwise included by `include`.
  required final pulumi.Input<List<GetTokenValidationRulesSelectorExclude>>
  excludes,

  /// Select all matching operations.
  required final pulumi.Input<List<GetTokenValidationRulesSelectorInclude>>
  includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetTokenValidationRulesSelectorExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTokenValidationRulesSelectorExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includes':
          pulumi.Input.mapInputValue<
            List<GetTokenValidationRulesSelectorInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTokenValidationRulesSelectorInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTokenValidationRulesSelectorExclude.fromMap,
        ),
      ),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTokenValidationRulesSelectorInclude.fromMap,
        ),
      ),
    );
  }
}
