// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information on the user an incident is assigned to
class const IncidentOwnerInfoResponse({
  /// The name of the user the incident is assigned to.
  final pulumi.Input<String?>? assignedTo,

  /// The email of the user the incident is assigned to.
  final pulumi.Input<String?>? email,

  /// The object id of the user the incident is assigned to.
  final pulumi.Input<String?>? objectId,

  /// The type of the owner the incident is assigned to.
  final pulumi.Input<String?>? ownerType,

  /// The user principal name of the user the incident is assigned to.
  final pulumi.Input<String?>? userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedTo': ?assignedTo,
      'email': ?email,
      'objectId': ?objectId,
      'ownerType': ?ownerType,
      'userPrincipalName': ?userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedTo: pulumi.decodeOptionalInput(
        map['assignedTo'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      ownerType: pulumi.decodeOptionalInput(
        map['ownerType'],
        pulumi.decodeString,
      ),
      userPrincipalName: pulumi.decodeOptionalInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
