// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_principal_application_assignments_application_assignment.dart';

/// Result data returned by getPrincipalApplicationAssignments.
class const GetPrincipalApplicationAssignmentsResult({
  /// List of principals assigned to the application. See the `applicationAssignments` attribute reference below.
  final List<GetPrincipalApplicationAssignmentsApplicationAssignment>?
  applicationAssignments,
  final String? id,
  final String? instanceArn,

  /// An identifier for an object in IAM Identity Center, such as a user or group.
  final String? principalId,

  /// Entity type for which the assignment will be created. Valid values are `USER` or `GROUP`.
  final String? principalType,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAssignments': ?switch (applicationAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPrincipalApplicationAssignmentsApplicationAssignment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceArn': ?instanceArn,
      'principalId': ?principalId,
      'principalType': ?principalType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAssignments: pulumi.decodeOptional(
        map['applicationAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrincipalApplicationAssignmentsApplicationAssignment.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceArn: pulumi.decodeOptional(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptional(
        map['principalType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
