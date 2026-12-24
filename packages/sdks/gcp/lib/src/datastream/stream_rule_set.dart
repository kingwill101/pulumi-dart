// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_rule_set_customization_rule.dart';
import 'stream_rule_set_object_filter.dart';

class const StreamRuleSet({
  /// List of customization rules to apply.
  /// Structure is documented below.
  required final pulumi.Input<List<StreamRuleSetCustomizationRule>>
  customizationRules,

  /// Object filter to apply the customization rules to.
  /// Structure is documented below.
  required final pulumi.Input<StreamRuleSetObjectFilter> objectFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizationRules':
          pulumi.Input.mapInputValue<
            List<StreamRuleSetCustomizationRule>,
            List<Map<String, dynamic>>
          >(
            customizationRules,
            (value) =>
                pulumi.Input.encodeList<
                  StreamRuleSetCustomizationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'objectFilter':
          pulumi.Input.mapInputValue<
            StreamRuleSetObjectFilter,
            Map<String, dynamic>
          >(objectFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizationRules: pulumi.decodeInput(
        map['customizationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamRuleSetCustomizationRule.fromMap,
        ),
      ),
      objectFilter: pulumi.decodeObjectInput(
        map['objectFilter'],
        StreamRuleSetObjectFilter.fromMap,
      ),
    );
  }
}
