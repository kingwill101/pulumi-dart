import 'package:pulumi/pulumi.dart' as pulumi;

import 'boolean_condition_properties.dart';
import 'property_array_changed_condition_properties.dart';
import 'property_array_condition_properties.dart';
import 'property_changed_condition_properties.dart';
import 'property_condition_properties.dart';

/// Describes an automation rule condition with boolean operators.
class const AutomationRuleBooleanCondition({
  final pulumi.Input<List<dynamic>?>? innerConditions,

  /// Describes a boolean condition operator.
  final pulumi.Input<dynamic>? operator,
}) {
  /// Typed view of [innerConditions].
  pulumi.Output<List<AutomationRuleBooleanConditionInnerConditionsUnion>?>?
  get innerConditionsValue => innerConditions
      ?.toOutput()
      .apply<List<AutomationRuleBooleanConditionInnerConditionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<AutomationRuleBooleanConditionInnerConditionsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AutomationRuleBooleanConditionInnerConditionsUnion
                  >(
                    items,
                    AutomationRuleBooleanConditionInnerConditionsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'innerConditions': ?innerConditions,
      'operator': ?operator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      innerConditions: pulumi.decodeOptionalInput(
        map['innerConditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      operator: pulumi.decodeOptionalInput(map['operator'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'conditionType' wire property.
sealed class AutomationRuleBooleanConditionInnerConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRuleBooleanConditionInnerConditionsUnion item => item,
    BooleanConditionProperties item =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsBooleanConditionProperties(
        item,
      ),
    PropertyConditionProperties item =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyConditionProperties(
        item,
      ),
    PropertyArrayConditionProperties item =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyArrayConditionProperties(
        item,
      ),
    PropertyArrayChangedConditionProperties item =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyArrayChangedConditionProperties(
        item,
      ),
    PropertyChangedConditionProperties item =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyChangedConditionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AutomationRuleBooleanConditionInnerConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutomationRuleBooleanConditionInnerConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['conditionType']) {
    'Boolean' =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsBooleanConditionProperties(
        BooleanConditionProperties.fromMap(map),
      ),
    'Property' =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyConditionProperties(
        PropertyConditionProperties.fromMap(map),
      ),
    'PropertyArray' =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyArrayConditionProperties(
        PropertyArrayConditionProperties.fromMap(map),
      ),
    'PropertyArrayChanged' =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyArrayChangedConditionProperties(
        PropertyArrayChangedConditionProperties.fromMap(map),
      ),
    'PropertyChanged' =>
      AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyChangedConditionProperties(
        PropertyChangedConditionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRuleBooleanConditionInnerConditionsUnion discriminator',
    ),
  };
}

final class const AutomationRuleBooleanConditionInnerConditionsUnionAsBooleanConditionProperties(
  final BooleanConditionProperties value,
) extends AutomationRuleBooleanConditionInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Boolean',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyConditionProperties(
  final PropertyConditionProperties value,
) extends AutomationRuleBooleanConditionInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Property',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyArrayConditionProperties(
  final PropertyArrayConditionProperties value,
) extends AutomationRuleBooleanConditionInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArray',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyArrayChangedConditionProperties(
  final PropertyArrayChangedConditionProperties value,
) extends AutomationRuleBooleanConditionInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArrayChanged',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionInnerConditionsUnionAsPropertyChangedConditionProperties(
  final PropertyChangedConditionProperties value,
) extends AutomationRuleBooleanConditionInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyChanged',
    ...value.toMap(),
  };
}
