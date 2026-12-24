// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_rules_list_result_selector_exclude.dart';
import 'get_token_validation_rules_list_result_selector_include.dart';

class const GetTokenValidationRulesListResultSelector({
  /// Ignore operations that were otherwise included by `include`.
  required final pulumi.Input<
    List<GetTokenValidationRulesListResultSelectorExclude>
  >
  excludes,

  /// Select all matching operations.
  required final pulumi.Input<
    List<GetTokenValidationRulesListResultSelectorInclude>
  >
  includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetTokenValidationRulesListResultSelectorExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTokenValidationRulesListResultSelectorExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includes':
          pulumi.Input.mapInputValue<
            List<GetTokenValidationRulesListResultSelectorInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTokenValidationRulesListResultSelectorInclude,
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
          GetTokenValidationRulesListResultSelectorExclude.fromMap,
        ),
      ),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTokenValidationRulesListResultSelectorInclude.fromMap,
        ),
      ),
    );
  }
}
