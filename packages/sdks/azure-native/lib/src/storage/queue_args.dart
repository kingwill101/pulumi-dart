// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_queue_args_doc}
/// The set of arguments for Queue.
/// {@endtemplate}
/// {@macro pulumi_storage_queue_args_doc}
class const QueueArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// A name-value pair that represents queue metadata.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// A queue name must be unique within a storage account and must be between 3 and 63 characters.The name must comprise of lowercase alphanumeric and dash(-) characters only, it should begin and end with an alphanumeric character and it cannot have two consecutive dash(-) characters.
  final pulumi.Input<String?>? queueName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'metadata': ?metadata,
      'queueName': ?queueName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
