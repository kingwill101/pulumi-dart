// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDestinationsStorageBlobDirect({
  /// The Storage Container name.
  required final pulumi.Input<String> containerName,

  /// The name which should be used for this destination. This name should be unique across all destinations regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// The resource ID of the Storage Account.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'name': name,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
