// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_condition_model_properties.dart';
import 'label_name_condition_model_properties.dart';

/// Definition of Condition
class const Condition({
  /// A single action condition.
  final pulumi.Input<ActionConditionModelProperties?>? actionCondition,

  /// A single label name condition.
  final pulumi.Input<LabelNameConditionModelProperties?>? labelNameCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionCondition':
          ?pulumi.Input.mapOptionalInputValue<
            ActionConditionModelProperties,
            Map<String, dynamic>
          >(actionCondition, (value) => value.toMap()),
      'labelNameCondition':
          ?pulumi.Input.mapOptionalInputValue<
            LabelNameConditionModelProperties,
            Map<String, dynamic>
          >(labelNameCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionCondition: pulumi.decodeOptionalObjectInput(
        map['actionCondition'],
        ActionConditionModelProperties.fromMap,
      ),
      labelNameCondition: pulumi.decodeOptionalObjectInput(
        map['labelNameCondition'],
        LabelNameConditionModelProperties.fromMap,
      ),
    );
  }
}
