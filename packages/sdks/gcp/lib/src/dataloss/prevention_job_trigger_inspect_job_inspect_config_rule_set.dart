// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_inspect_config_rule_set_info_type.dart';
import 'prevention_job_trigger_inspect_job_inspect_config_rule_set_rule.dart';

class const PreventionJobTriggerInspectJobInspectConfigRuleSet({
  /// List of infoTypes this rule set is applied to.
  /// Structure is documented below.
  final pulumi.Input<
    List<PreventionJobTriggerInspectJobInspectConfigRuleSetInfoType>?
  >?
  infoTypes,

  /// Set of rules to be applied to infoTypes. The rules are applied in order.
  /// Structure is documented below.
  required final pulumi.Input<
    List<PreventionJobTriggerInspectJobInspectConfigRuleSetRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionJobTriggerInspectJobInspectConfigRuleSetInfoType>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobInspectConfigRuleSetInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rules':
          pulumi.Input.mapInputValue<
            List<PreventionJobTriggerInspectJobInspectConfigRuleSetRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobInspectConfigRuleSetRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypes: pulumi.decodeOptionalInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobInspectConfigRuleSetInfoType.fromMap,
        ),
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobInspectConfigRuleSetRule.fromMap,
        ),
      ),
    );
  }
}
