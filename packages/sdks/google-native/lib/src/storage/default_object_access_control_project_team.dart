// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The project team associated with the entity, if any.
class const DefaultObjectAccessControlProjectTeam({
  /// The project number.
  final pulumi.Input<String?>? projectNumber,

  /// The team.
  final pulumi.Input<String?>? team,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectNumber': ?projectNumber, 'team': ?team};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectNumber: pulumi.decodeOptionalInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      team: pulumi.decodeOptionalInput(map['team'], pulumi.decodeString),
    );
  }
}
