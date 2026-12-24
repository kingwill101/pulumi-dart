// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_response.dart';

/// Details of the policy
class const PolicyAssignmentPropertiesPolicyResponse({
  /// Id of the policy
  final pulumi.Input<String?>? id,

  /// The name of the entity last modified it
  required final pulumi.Input<PrincipalResponse> lastModifiedBy,

  /// The last modified date time.
  final pulumi.Input<String?>? lastModifiedDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'lastModifiedBy':
          pulumi.Input.mapInputValue<PrincipalResponse, Map<String, dynamic>>(
            lastModifiedBy,
            (value) => value.toMap(),
          ),
      'lastModifiedDateTime': ?lastModifiedDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lastModifiedBy: pulumi.decodeObjectInput(
        map['lastModifiedBy'],
        PrincipalResponse.fromMap,
      ),
      lastModifiedDateTime: pulumi.decodeOptionalInput(
        map['lastModifiedDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
