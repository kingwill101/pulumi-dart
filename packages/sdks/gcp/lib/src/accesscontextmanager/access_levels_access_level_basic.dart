// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_levels_access_level_basic_condition.dart';

class const AccessLevelsAccessLevelBasic({
  /// How the conditions list should be combined to determine if a request
  /// is granted this AccessLevel. If AND is used, each Condition in
  /// conditions must be satisfied for the AccessLevel to be applied. If
  /// OR is used, at least one Condition in conditions must be satisfied
  /// for the AccessLevel to be applied.
  /// Default value is `AND`.
  /// Possible values are: `AND`, `OR`.
  final pulumi.Input<String?>? combiningFunction,

  /// A set of requirements for the AccessLevel to be granted.
  /// Structure is documented below.
  required final pulumi.Input<List<AccessLevelsAccessLevelBasicCondition>>
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'combiningFunction': ?combiningFunction,
      'conditions':
          pulumi.Input.mapInputValue<
            List<AccessLevelsAccessLevelBasicCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  AccessLevelsAccessLevelBasicCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      combiningFunction: pulumi.decodeOptionalInput(
        map['combiningFunction'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessLevelsAccessLevelBasicCondition.fromMap,
        ),
      ),
    );
  }
}
