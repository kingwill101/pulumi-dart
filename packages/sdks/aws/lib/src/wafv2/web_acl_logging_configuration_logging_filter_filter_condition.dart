// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_logging_configuration_logging_filter_filter_condition_action_condition.dart';
import 'web_acl_logging_configuration_logging_filter_filter_condition_label_name_condition.dart';

class const WebAclLoggingConfigurationLoggingFilterFilterCondition({
  /// Configuration for a single action condition. See `actionCondition` Block below for more details.
  final pulumi.Input<
    WebAclLoggingConfigurationLoggingFilterFilterConditionActionCondition?
  >?
  actionCondition,

  /// Condition for a single label name. See `labelNameCondition` Block below for more details.
  final pulumi.Input<
    WebAclLoggingConfigurationLoggingFilterFilterConditionLabelNameCondition?
  >?
  labelNameCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionCondition':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclLoggingConfigurationLoggingFilterFilterConditionActionCondition,
            Map<String, dynamic>
          >(actionCondition, (value) => value.toMap()),
      'labelNameCondition':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclLoggingConfigurationLoggingFilterFilterConditionLabelNameCondition,
            Map<String, dynamic>
          >(labelNameCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionCondition: pulumi.decodeOptionalObjectInput(
        map['actionCondition'],
        WebAclLoggingConfigurationLoggingFilterFilterConditionActionCondition
            .fromMap,
      ),
      labelNameCondition: pulumi.decodeOptionalObjectInput(
        map['labelNameCondition'],
        WebAclLoggingConfigurationLoggingFilterFilterConditionLabelNameCondition
            .fromMap,
      ),
    );
  }
}
