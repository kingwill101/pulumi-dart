// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetAppsyncTarget({
  /// Contains the GraphQL mutation to be parsed and executed.
  final pulumi.Input<String?>? graphqlOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'graphqlOperation': ?graphqlOperation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graphqlOperation: pulumi.decodeOptionalInput(
        map['graphqlOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
