import 'package:pulumi/pulumi.dart' as pulumi;

import 'boolean_condition_properties_response.dart';
import 'property_array_changed_condition_properties_response.dart';
import 'property_array_condition_properties_response.dart';
import 'property_changed_condition_properties_response.dart';
import 'property_condition_properties_response.dart';

/// Describes automation rule triggering logic.
class const AutomationRuleTriggeringLogicResponse({
  /// The conditions to evaluate to determine if the automation rule should be triggered on a given object.
  final pulumi.Input<List<dynamic>?>? conditions,

  /// Determines when the automation rule should automatically expire and be disabled.
  final pulumi.Input<String?>? expirationTimeUtc,

  /// Determines whether the automation rule is enabled or disabled.
  required final pulumi.Input<bool> isEnabled,
  required final pulumi.Input<String> triggersOn,
  required final pulumi.Input<String> triggersWhen,
}) {
  /// Typed view of [conditions].
  pulumi.Output<List<AutomationRuleTriggeringLogicResponseConditionsUnion>?>?
  get conditionsValue => conditions
      ?.toOutput()
      .apply<List<AutomationRuleTriggeringLogicResponseConditionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<AutomationRuleTriggeringLogicResponseConditionsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AutomationRuleTriggeringLogicResponseConditionsUnion
                  >(
                    items,
                    AutomationRuleTriggeringLogicResponseConditionsUnion
                        .fromValue,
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
      triggersOn: pulumi.decodeInput(map['triggersOn'], pulumi.decodeString),
      triggersWhen: pulumi.decodeInput(
        map['triggersWhen'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'conditionType' wire property.
sealed class AutomationRuleTriggeringLogicResponseConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRuleTriggeringLogicResponseConditionsUnion item => item,
    BooleanConditionPropertiesResponse item =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsBooleanConditionPropertiesResponse(
        item,
      ),
    PropertyConditionPropertiesResponse item =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyConditionPropertiesResponse(
        item,
      ),
    PropertyArrayConditionPropertiesResponse item =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyArrayConditionPropertiesResponse(
        item,
      ),
    PropertyArrayChangedConditionPropertiesResponse item =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
        item,
      ),
    PropertyChangedConditionPropertiesResponse item =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyChangedConditionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AutomationRuleTriggeringLogicResponseConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutomationRuleTriggeringLogicResponseConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['conditionType']) {
    'Boolean' =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsBooleanConditionPropertiesResponse(
        BooleanConditionPropertiesResponse.fromMap(map),
      ),
    'Property' =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyConditionPropertiesResponse(
        PropertyConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyArray' =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyArrayConditionPropertiesResponse(
        PropertyArrayConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyArrayChanged' =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
        PropertyArrayChangedConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyChanged' =>
      AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyChangedConditionPropertiesResponse(
        PropertyChangedConditionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRuleTriggeringLogicResponseConditionsUnion discriminator',
    ),
  };
}

final class const AutomationRuleTriggeringLogicResponseConditionsUnionAsBooleanConditionPropertiesResponse(
  final BooleanConditionPropertiesResponse value,
) extends AutomationRuleTriggeringLogicResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Boolean',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyConditionPropertiesResponse(
  final PropertyConditionPropertiesResponse value,
) extends AutomationRuleTriggeringLogicResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Property',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyArrayConditionPropertiesResponse(
  final PropertyArrayConditionPropertiesResponse value,
) extends AutomationRuleTriggeringLogicResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArray',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
  final PropertyArrayChangedConditionPropertiesResponse value,
) extends AutomationRuleTriggeringLogicResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArrayChanged',
    ...value.toMap(),
  };
}

final class const AutomationRuleTriggeringLogicResponseConditionsUnionAsPropertyChangedConditionPropertiesResponse(
  final PropertyChangedConditionPropertiesResponse value,
) extends AutomationRuleTriggeringLogicResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyChanged',
    ...value.toMap(),
  };
}
