// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The project team associated with the entity, if any.
class const DefaultObjectAccessControlProjectTeamResponse({
  /// The project number.
  required final pulumi.Input<String> projectNumber,

  /// The team.
  required final pulumi.Input<String> team,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectNumber': projectNumber, 'team': team};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectNumber: pulumi.decodeInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      team: pulumi.decodeInput(map['team'], pulumi.decodeString),
    );
  }
}
