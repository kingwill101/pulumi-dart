// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageQueueMessageResponse({
  /// Gets or sets the message.
  final pulumi.Input<String?>? message,

  /// Gets or sets the queue name.
  final pulumi.Input<String?>? queueName,

  /// Gets or sets the SAS key.
  final pulumi.Input<String?>? sasToken,

  /// Gets or sets the storage account name.
  final pulumi.Input<String?>? storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'queueName': ?queueName,
      'sasToken': ?sasToken,
      'storageAccount': ?storageAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      storageAccount: pulumi.decodeOptionalInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
