// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'users_or_service_principal_set.dart';

/// The PIM Only Mode settings.
class const PIMOnlyModeSettings({
  /// The list of excluded assignment types allowed.
  final pulumi.Input<List<dynamic>?>? excludedAssignmentTypes,

  /// The list of excluded entities that the rule does not apply to.
  final pulumi.Input<List<UsersOrServicePrincipalSet>?>? excludes,

  /// Determines whether the setting is enabled, disabled or report only.
  final pulumi.Input<dynamic>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedAssignmentTypes': ?excludedAssignmentTypes,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<UsersOrServicePrincipalSet>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  UsersOrServicePrincipalSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedAssignmentTypes: pulumi.decodeOptionalInput(
        map['excludedAssignmentTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) =>
            pulumi.decodeObjectList(value, UsersOrServicePrincipalSet.fromMap),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
    );
  }
}
