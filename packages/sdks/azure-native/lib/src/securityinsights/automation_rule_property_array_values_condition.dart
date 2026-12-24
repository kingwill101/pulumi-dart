import 'package:pulumi/pulumi.dart' as pulumi;

import 'boolean_condition_properties.dart';
import 'property_array_changed_condition_properties.dart';
import 'property_array_condition_properties.dart';
import 'property_changed_condition_properties.dart';
import 'property_condition_properties.dart';

/// Describes an automation rule condition on array properties.
class const AutomationRulePropertyArrayValuesCondition({
  /// Describes an array condition evaluation type.
  final pulumi.Input<dynamic>? arrayConditionType,

  /// Describes an array condition evaluated array type.
  final pulumi.Input<dynamic>? arrayType,
  final pulumi.Input<List<dynamic>?>? itemConditions,
}) {
  /// Typed view of [itemConditions].
  pulumi.Output<
    List<AutomationRulePropertyArrayValuesConditionItemConditionsUnion>?
  >?
  get itemConditionsValue =>
      itemConditions?.toOutput().apply<
        List<AutomationRulePropertyArrayValuesConditionItemConditionsUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AutomationRulePropertyArrayValuesConditionItemConditionsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AutomationRulePropertyArrayValuesConditionItemConditionsUnion
                  >(
                    items,
                    AutomationRulePropertyArrayValuesConditionItemConditionsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayConditionType': ?arrayConditionType,
      'arrayType': ?arrayType,
      'itemConditions': ?itemConditions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayConditionType: pulumi.decodeOptionalInput(
        map['arrayConditionType'],
        (value) => value,
      ),
      arrayType: pulumi.decodeOptionalInput(map['arrayType'], (value) => value),
      itemConditions: pulumi.decodeOptionalInput(
        map['itemConditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'conditionType' wire property.
sealed class AutomationRulePropertyArrayValuesConditionItemConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRulePropertyArrayValuesConditionItemConditionsUnion item => item,
    BooleanConditionProperties item =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsBooleanConditionProperties(
        item,
      ),
    PropertyConditionProperties item =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyConditionProperties(
        item,
      ),
    PropertyArrayConditionProperties item =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyArrayConditionProperties(
        item,
      ),
    PropertyArrayChangedConditionProperties item =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyArrayChangedConditionProperties(
        item,
      ),
    PropertyChangedConditionProperties item =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyChangedConditionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AutomationRulePropertyArrayValuesConditionItemConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutomationRulePropertyArrayValuesConditionItemConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['conditionType']) {
    'Boolean' =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsBooleanConditionProperties(
        BooleanConditionProperties.fromMap(map),
      ),
    'Property' =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyConditionProperties(
        PropertyConditionProperties.fromMap(map),
      ),
    'PropertyArray' =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyArrayConditionProperties(
        PropertyArrayConditionProperties.fromMap(map),
      ),
    'PropertyArrayChanged' =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyArrayChangedConditionProperties(
        PropertyArrayChangedConditionProperties.fromMap(map),
      ),
    'PropertyChanged' =>
      AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyChangedConditionProperties(
        PropertyChangedConditionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRulePropertyArrayValuesConditionItemConditionsUnion discriminator',
    ),
  };
}

final class const AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsBooleanConditionProperties(
  final BooleanConditionProperties value,
) extends AutomationRulePropertyArrayValuesConditionItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Boolean',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyConditionProperties(
  final PropertyConditionProperties value,
) extends AutomationRulePropertyArrayValuesConditionItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Property',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyArrayConditionProperties(
  final PropertyArrayConditionProperties value,
) extends AutomationRulePropertyArrayValuesConditionItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArray',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyArrayChangedConditionProperties(
  final PropertyArrayChangedConditionProperties value,
) extends AutomationRulePropertyArrayValuesConditionItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArrayChanged',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionItemConditionsUnionAsPropertyChangedConditionProperties(
  final PropertyChangedConditionProperties value,
) extends AutomationRulePropertyArrayValuesConditionItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyChanged',
    ...value.toMap(),
  };
}
