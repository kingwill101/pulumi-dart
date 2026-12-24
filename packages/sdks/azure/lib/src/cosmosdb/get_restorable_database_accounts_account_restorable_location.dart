// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRestorableDatabaseAccountsAccountRestorableLocation({
  /// The creation time of the regional Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> creationTime,

  /// The deletion time of the regional Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> deletionTime,

  /// The location where the Cosmos DB Database Account.
  required final pulumi.Input<String> location,

  /// The instance ID of the regional Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> regionalDatabaseAccountInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': creationTime,
      'deletionTime': deletionTime,
      'location': location,
      'regionalDatabaseAccountInstanceId': regionalDatabaseAccountInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deletionTime: pulumi.decodeInput(
        map['deletionTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      regionalDatabaseAccountInstanceId: pulumi.decodeInput(
        map['regionalDatabaseAccountInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
