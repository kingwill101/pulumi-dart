// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_restorable_database_accounts_account_restorable_location.dart';

class const GetRestorableDatabaseAccountsAccount({
  /// The API type of the Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> apiType,

  /// The creation time of the regional Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> creationTime,

  /// The deletion time of the regional Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> deletionTime,

  /// The ID of the Cosmos DB Restorable Database Account.
  required final pulumi.Input<String> id,

  /// One or more `restorableLocations` blocks as defined below.
  required final pulumi.Input<
    List<GetRestorableDatabaseAccountsAccountRestorableLocation>
  >
  restorableLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiType': apiType,
      'creationTime': creationTime,
      'deletionTime': deletionTime,
      'id': id,
      'restorableLocations':
          pulumi.Input.mapInputValue<
            List<GetRestorableDatabaseAccountsAccountRestorableLocation>,
            List<Map<String, dynamic>>
          >(
            restorableLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetRestorableDatabaseAccountsAccountRestorableLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiType: pulumi.decodeInput(map['apiType'], pulumi.decodeString),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deletionTime: pulumi.decodeInput(
        map['deletionTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      restorableLocations: pulumi.decodeInput(
        map['restorableLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRestorableDatabaseAccountsAccountRestorableLocation.fromMap,
        ),
      ),
    );
  }
}
