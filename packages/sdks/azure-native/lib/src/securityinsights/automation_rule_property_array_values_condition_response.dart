import 'package:pulumi/pulumi.dart' as pulumi;

import 'boolean_condition_properties_response.dart';
import 'property_array_changed_condition_properties_response.dart';
import 'property_array_condition_properties_response.dart';
import 'property_changed_condition_properties_response.dart';
import 'property_condition_properties_response.dart';

/// Describes an automation rule condition on array properties.
class const AutomationRulePropertyArrayValuesConditionResponse({
  /// Describes an array condition evaluation type.
  final pulumi.Input<String?>? arrayConditionType,

  /// Describes an array condition evaluated array type.
  final pulumi.Input<String?>? arrayType,
  final pulumi.Input<List<dynamic>?>? itemConditions,
}) {
  /// Typed view of [itemConditions].
  pulumi.Output<
    List<AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion>?
  >?
  get itemConditionsValue =>
      itemConditions?.toOutput().apply<
        List<
          AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
                  >(
                    items,
                    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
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
        pulumi.decodeString,
      ),
      arrayType: pulumi.decodeOptionalInput(
        map['arrayType'],
        pulumi.decodeString,
      ),
      itemConditions: pulumi.decodeOptionalInput(
        map['itemConditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'conditionType' wire property.
sealed class AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
    item =>
      item,
    BooleanConditionPropertiesResponse item =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsBooleanConditionPropertiesResponse(
        item,
      ),
    PropertyConditionPropertiesResponse item =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyConditionPropertiesResponse(
        item,
      ),
    PropertyArrayConditionPropertiesResponse item =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyArrayConditionPropertiesResponse(
        item,
      ),
    PropertyArrayChangedConditionPropertiesResponse item =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
        item,
      ),
    PropertyChangedConditionPropertiesResponse item =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyChangedConditionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['conditionType']) {
    'Boolean' =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsBooleanConditionPropertiesResponse(
        BooleanConditionPropertiesResponse.fromMap(map),
      ),
    'Property' =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyConditionPropertiesResponse(
        PropertyConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyArray' =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyArrayConditionPropertiesResponse(
        PropertyArrayConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyArrayChanged' =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
        PropertyArrayChangedConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyChanged' =>
      AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyChangedConditionPropertiesResponse(
        PropertyChangedConditionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion discriminator',
    ),
  };
}

final class const AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsBooleanConditionPropertiesResponse(
  final BooleanConditionPropertiesResponse value,
) extends
    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Boolean',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyConditionPropertiesResponse(
  final PropertyConditionPropertiesResponse value,
) extends
    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Property',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyArrayConditionPropertiesResponse(
  final PropertyArrayConditionPropertiesResponse value,
) extends
    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArray',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
  final PropertyArrayChangedConditionPropertiesResponse value,
) extends
    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArrayChanged',
    ...value.toMap(),
  };
}

final class const AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnionAsPropertyChangedConditionPropertiesResponse(
  final PropertyChangedConditionPropertiesResponse value,
) extends
    AutomationRulePropertyArrayValuesConditionResponseItemConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyChanged',
    ...value.toMap(),
  };
}
