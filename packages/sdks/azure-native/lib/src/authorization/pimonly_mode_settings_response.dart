// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'users_or_service_principal_set_response.dart';

/// The PIM Only Mode settings.
class const PIMOnlyModeSettingsResponse({
  /// The list of excluded assignment types allowed.
  final pulumi.Input<List<String>?>? excludedAssignmentTypes,

  /// The list of excluded entities that the rule does not apply to.
  final pulumi.Input<List<UsersOrServicePrincipalSetResponse>?>? excludes,

  /// Determines whether the setting is enabled, disabled or report only.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedAssignmentTypes': ?excludedAssignmentTypes,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<UsersOrServicePrincipalSetResponse>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  UsersOrServicePrincipalSetResponse,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          UsersOrServicePrincipalSetResponse.fromMap,
        ),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
