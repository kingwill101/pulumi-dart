// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_levels_access_level_basic.dart';
import 'access_levels_access_level_custom.dart';

class const AccessLevelsAccessLevel({
  /// A set of predefined conditions for the access level and a combining function.
  /// Structure is documented below.
  final pulumi.Input<AccessLevelsAccessLevelBasic?>? basic,

  /// Custom access level conditions are set using the Cloud Common Expression Language to represent the necessary conditions for the level to apply to a request.
  /// See CEL spec at: https://github.com/google/cel-spec.
  /// Structure is documented below.
  final pulumi.Input<AccessLevelsAccessLevelCustom?>? custom,

  /// Description of the AccessLevel and its use. Does not affect behavior.
  final pulumi.Input<String?>? description,

  /// Resource name for the Access Level. The shortName component must begin
  /// with a letter and only include alphanumeric and '_'.
  /// Format: accessPolicies/{policy_id}/accessLevels/{short_name}
  required final pulumi.Input<String> name,

  /// Human readable title. Must be unique within the Policy.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic':
          ?pulumi.Input.mapOptionalInputValue<
            AccessLevelsAccessLevelBasic,
            Map<String, dynamic>
          >(basic, (value) => value.toMap()),
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            AccessLevelsAccessLevelCustom,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'description': ?description,
      'name': name,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basic: pulumi.decodeOptionalObjectInput(
        map['basic'],
        AccessLevelsAccessLevelBasic.fromMap,
      ),
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        AccessLevelsAccessLevelCustom.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
