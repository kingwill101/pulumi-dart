// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefaultObjectAccessControlProjectTeam({
  /// The project team associated with the entity
  final pulumi.Input<String?>? projectNumber,

  /// The team.
  /// Possible values are: `editors`, `owners`, `viewers`.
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
