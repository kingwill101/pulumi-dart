// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_assignments_application_assignment.dart';

/// Result data returned by getApplicationAssignments.
class const GetApplicationAssignmentsResult({
  /// ARN of the application.
  final String? applicationArn,

  /// List of principals assigned to the application. See the `applicationAssignments` attribute reference below.
  final List<GetApplicationAssignmentsApplicationAssignment>?
  applicationAssignments,
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'applicationAssignments': ?switch (applicationAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationAssignmentsApplicationAssignment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptional(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      applicationAssignments: pulumi.decodeOptional(
        map['applicationAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationAssignmentsApplicationAssignment.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
