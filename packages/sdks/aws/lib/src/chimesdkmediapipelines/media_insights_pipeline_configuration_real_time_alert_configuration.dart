// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'media_insights_pipeline_configuration_real_time_alert_configuration_rule.dart';

class const MediaInsightsPipelineConfigurationRealTimeAlertConfiguration({
  /// Disables real time alert rules.
  final pulumi.Input<bool?>? disabled,

  /// Collection of real time alert rules
  required final pulumi.Input<
    List<MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<
              MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRule
            >,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRule
              .fromMap,
        ),
      ),
    );
  }
}
