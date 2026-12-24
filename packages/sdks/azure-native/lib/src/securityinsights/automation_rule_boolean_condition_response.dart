import 'package:pulumi/pulumi.dart' as pulumi;

import 'boolean_condition_properties_response.dart';
import 'property_array_changed_condition_properties_response.dart';
import 'property_array_condition_properties_response.dart';
import 'property_changed_condition_properties_response.dart';
import 'property_condition_properties_response.dart';

/// Describes an automation rule condition with boolean operators.
class const AutomationRuleBooleanConditionResponse({
  final pulumi.Input<List<dynamic>?>? innerConditions,

  /// Describes a boolean condition operator.
  final pulumi.Input<String?>? operator,
}) {
  /// Typed view of [innerConditions].
  pulumi.Output<
    List<AutomationRuleBooleanConditionResponseInnerConditionsUnion>?
  >?
  get innerConditionsValue => innerConditions
      ?.toOutput()
      .apply<List<AutomationRuleBooleanConditionResponseInnerConditionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<AutomationRuleBooleanConditionResponseInnerConditionsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AutomationRuleBooleanConditionResponseInnerConditionsUnion
                  >(
                    items,
                    AutomationRuleBooleanConditionResponseInnerConditionsUnion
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
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'conditionType' wire property.
sealed class AutomationRuleBooleanConditionResponseInnerConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRuleBooleanConditionResponseInnerConditionsUnion item => item,
    BooleanConditionPropertiesResponse item =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsBooleanConditionPropertiesResponse(
        item,
      ),
    PropertyConditionPropertiesResponse item =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyConditionPropertiesResponse(
        item,
      ),
    PropertyArrayConditionPropertiesResponse item =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyArrayConditionPropertiesResponse(
        item,
      ),
    PropertyArrayChangedConditionPropertiesResponse item =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
        item,
      ),
    PropertyChangedConditionPropertiesResponse item =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyChangedConditionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AutomationRuleBooleanConditionResponseInnerConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutomationRuleBooleanConditionResponseInnerConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['conditionType']) {
    'Boolean' =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsBooleanConditionPropertiesResponse(
        BooleanConditionPropertiesResponse.fromMap(map),
      ),
    'Property' =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyConditionPropertiesResponse(
        PropertyConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyArray' =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyArrayConditionPropertiesResponse(
        PropertyArrayConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyArrayChanged' =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
        PropertyArrayChangedConditionPropertiesResponse.fromMap(map),
      ),
    'PropertyChanged' =>
      AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyChangedConditionPropertiesResponse(
        PropertyChangedConditionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRuleBooleanConditionResponseInnerConditionsUnion discriminator',
    ),
  };
}

final class const AutomationRuleBooleanConditionResponseInnerConditionsUnionAsBooleanConditionPropertiesResponse(
  final BooleanConditionPropertiesResponse value,
) extends AutomationRuleBooleanConditionResponseInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Boolean',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyConditionPropertiesResponse(
  final PropertyConditionPropertiesResponse value,
) extends AutomationRuleBooleanConditionResponseInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'Property',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyArrayConditionPropertiesResponse(
  final PropertyArrayConditionPropertiesResponse value,
) extends AutomationRuleBooleanConditionResponseInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArray',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyArrayChangedConditionPropertiesResponse(
  final PropertyArrayChangedConditionPropertiesResponse value,
) extends AutomationRuleBooleanConditionResponseInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyArrayChanged',
    ...value.toMap(),
  };
}

final class const AutomationRuleBooleanConditionResponseInnerConditionsUnionAsPropertyChangedConditionPropertiesResponse(
  final PropertyChangedConditionPropertiesResponse value,
) extends AutomationRuleBooleanConditionResponseInnerConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'conditionType': 'PropertyChanged',
    ...value.toMap(),
  };
}
