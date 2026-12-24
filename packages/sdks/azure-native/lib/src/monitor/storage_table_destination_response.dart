// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageTableDestinationResponse({
  /// A friendly name for the destination.
  /// This name should be unique across all destinations (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// The resource ID of the storage account.
  final pulumi.Input<String?>? storageAccountResourceId,

  /// The name of the Storage Table.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'storageAccountResourceId': ?storageAccountResourceId,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
