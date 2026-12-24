// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of database instance
class const DatabaseInstanceProperties({
  /// Resource Id of existing database instance
  final pulumi.Input<String?>? databaseInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'databaseInstanceId': ?databaseInstanceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseInstanceId: pulumi.decodeOptionalInput(
        map['databaseInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
