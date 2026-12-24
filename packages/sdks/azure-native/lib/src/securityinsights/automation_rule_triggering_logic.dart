import 'package:pulumi/pulumi.dart' as pulumi;

import 'boolean_condition_properties.dart';
import 'property_array_changed_condition_properties.dart';
import 'property_array_condition_properties.dart';
import 'property_changed_condition_properties.dart';
import 'property_condition_properties.dart';

/// Describes automation rule triggering logic.
class const AutomationRuleTriggeringLogic({
  /// The conditions to evaluate to determine if the automation rule should be triggered on a given object.
  final pulumi.Input<List<dynamic>?>? conditions,

  /// Determines when the automation rule should automatically expire and be disabled.
  final pulumi.Input<String?>? expirationTimeUtc,

  /// Determines whether the automation rule is enabled or disabled.
  required final pulumi.Input<bool> isEnabled,
  required final pulumi.Input<dynamic> triggersOn,
  required final pulumi.Input<dynamic> triggersWhen,
}) {
  /// Typed view of [conditions].
  pulumi.Output<List<AutomationRuleTriggeringLogicConditionsUnion>?>?
  get conditionsValue => conditions
      ?.toOutput()
      .apply<List<AutomationRuleTriggeringLogicConditionsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<AutomationRuleTriggeringLogicConditionsUnion>>(
              value,
              (items) => pulumi
                  .decodeList<AutomationRuleTriggeringLogicConditionsUnion>(
                    items,
                    AutomationRuleTriggeringLogicConditionsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions': ?conditions,
      'expirationTimeUtc': ?expirationTimeUtc,
      'isEnabled': isEnabled,
      'triggersOn': triggersOn,
      'triggersWhen': triggersWhen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      expirationTimeUtc: pulumi.decodeOptionalInput(
        map['expirationTimeUtc'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      triggersOn: pulumi.decodeInput(map['triggersOn'], (value) => value),
      triggersWhen: pulumi.decodeInput(map['triggersWhen'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'conditionType' wire property.
sealed class AutomationRuleTriggeringLogicConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRuleTriggeringLogicConditionsUnion item => item,
    BooleanConditionProperties item =>
      AutomationRuleTriggeringLogicConditionsUnionAsBooleanConditionProperties(
        item,
      ),
    PropertyConditionProperties item =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyConditionProperties(
        item,
      ),
    PropertyArrayConditionProperties item =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyArrayConditionProperties(
        item,
      ),
    PropertyArrayChangedConditionProperties item =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyArrayChangedConditionProperties(
        item,
      ),
    PropertyChangedConditionProperties item =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyChangedConditionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AutomationRuleTriggeringLogicConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutomationRuleTriggeringLogicConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['conditionType']) {
    'Boolean' =>
      AutomationRuleTriggeringLogicConditionsUnionAsBooleanConditionProperties(
        BooleanConditionProperties.fromMap(map),
      ),
    'Property' =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyConditionProperties(
        PropertyConditionProperties.fromMap(map),
      ),
    'PropertyArray' =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyArrayConditionProperties(
        PropertyArrayConditionProperties.fromMap(map),
      ),
    'PropertyArrayChanged' =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyArrayChangedConditionProperties(
        PropertyArrayChangedConditionProperties.fromMap(map),
      ),
    'PropertyChanged' =>
      AutomationRuleTriggeringLogicConditionsUnionAsPropertyChangedConditionProperties(
        PropertyChangedConditionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRuleTriggeringLogicConditionsUnion discriminator',
    ),
  };
}

final class const AutomationRuleTriggeringLogicConditionsUnionAsBooleanConditionProperties(
  final BooleanConditionProperties value,
) extends AutomationRuleTriggeringLogicConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Boolean',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicConditionsUnionAsPropertyConditionProperties(
  final PropertyConditionProperties value,
) extends AutomationRuleTriggeringLogicConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Property',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicConditionsUnionAsPropertyArrayConditionProperties(
  final PropertyArrayConditionProperties value,
) extends AutomationRuleTriggeringLogicConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArray',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicConditionsUnionAsPropertyArrayChangedConditionProperties(
  final PropertyArrayChangedConditionProperties value,
) extends AutomationRuleTriggeringLogicConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArrayChanged',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicConditionsUnionAsPropertyChangedConditionProperties(
  final PropertyChangedConditionProperties value,
) extends AutomationRuleTriggeringLogicConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyChanged',
    ...value.toMap(),
  };
}
