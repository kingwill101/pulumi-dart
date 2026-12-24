// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_queue_get_queue_args_doc}
/// Arguments for getQueue.
/// {@endtemplate}
/// {@macro pulumi_storage_get_queue_get_queue_args_doc}
class const GetQueueArgs({
  /// A mapping of MetaData for this Queue.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the Queue.
  required final pulumi.Input<String> name,

  /// The name of the Storage Account where the Queue exists. This property will become Required in version 5.0 of the Provider.
  ///
  /// &gt; **Note:** One of `storageAccountName` or `storageAccountId` must be specified. When specifying `storageAccountId` the resource will use the Resource Manager API, rather than the Data Plane API.
  final pulumi.Input<String?>? storageAccountId,

  /// The name of the Storage Account where the Queue exists. This property is deprecated in favour of `storageAccountId`.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata': ?metadata,
      'name': name,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
