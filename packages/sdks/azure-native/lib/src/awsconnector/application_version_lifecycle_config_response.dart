// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'max_age_rule_response.dart';
import 'max_count_rule_response.dart';

/// Definition of ApplicationVersionLifecycleConfig
class const ApplicationVersionLifecycleConfigResponse({
  /// Specify a max age rule to restrict the length of time that application versions are retained for an application.
  final pulumi.Input<MaxAgeRuleResponse?>? maxAgeRule,

  /// Specify a max count rule to restrict the number of application versions that are retained for an application.
  final pulumi.Input<MaxCountRuleResponse?>? maxCountRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAgeRule':
          ?pulumi.Input.mapOptionalInputValue<
            MaxAgeRuleResponse,
            Map<String, dynamic>
          >(maxAgeRule, (value) => value.toMap()),
      'maxCountRule':
          ?pulumi.Input.mapOptionalInputValue<
            MaxCountRuleResponse,
            Map<String, dynamic>
          >(maxCountRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAgeRule: pulumi.decodeOptionalObjectInput(
        map['maxAgeRule'],
        MaxAgeRuleResponse.fromMap,
      ),
      maxCountRule: pulumi.decodeOptionalObjectInput(
        map['maxCountRule'],
        MaxCountRuleResponse.fromMap,
      ),
    );
  }
}
