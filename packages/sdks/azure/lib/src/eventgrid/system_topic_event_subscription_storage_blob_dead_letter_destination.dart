// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionStorageBlobDeadLetterDestination({
  /// Specifies the id of the storage account id where the storage blob is located.
  required final pulumi.Input<String> storageAccountId,

  /// Specifies the name of the Storage blob container that is the destination of the deadletter events.
  required final pulumi.Input<String> storageBlobContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageAccountId': storageAccountId,
      'storageBlobContainerName': storageBlobContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageBlobContainerName: pulumi.decodeInput(
        map['storageBlobContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
