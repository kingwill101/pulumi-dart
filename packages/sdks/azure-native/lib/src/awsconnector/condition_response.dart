// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_condition_model_properties_response.dart';
import 'label_name_condition_model_properties_response.dart';

/// Definition of Condition
class const ConditionResponse({
  /// A single action condition.
  final pulumi.Input<ActionConditionModelPropertiesResponse?>? actionCondition,

  /// A single label name condition.
  final pulumi.Input<LabelNameConditionModelPropertiesResponse?>?
  labelNameCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionCondition':
          ?pulumi.Input.mapOptionalInputValue<
            ActionConditionModelPropertiesResponse,
            Map<String, dynamic>
          >(actionCondition, (value) => value.toMap()),
      'labelNameCondition':
          ?pulumi.Input.mapOptionalInputValue<
            LabelNameConditionModelPropertiesResponse,
            Map<String, dynamic>
          >(labelNameCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionCondition: pulumi.decodeOptionalObjectInput(
        map['actionCondition'],
        ActionConditionModelPropertiesResponse.fromMap,
      ),
      labelNameCondition: pulumi.decodeOptionalObjectInput(
        map['labelNameCondition'],
        LabelNameConditionModelPropertiesResponse.fromMap,
      ),
    );
  }
}
