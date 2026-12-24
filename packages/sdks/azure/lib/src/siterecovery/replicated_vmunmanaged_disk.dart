// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatedVMUnmanagedDisk({
  /// Id of disk that should be replicated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> diskUri,

  /// Storage account that should be used for caching. Changing this forces a new resource to be created.
  required final pulumi.Input<String> stagingStorageAccountId,

  /// Storage account disk should belong to when a failover is done. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskUri': diskUri,
      'stagingStorageAccountId': stagingStorageAccountId,
      'targetStorageAccountId': targetStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskUri: pulumi.decodeInput(map['diskUri'], pulumi.decodeString),
      stagingStorageAccountId: pulumi.decodeInput(
        map['stagingStorageAccountId'],
        pulumi.decodeString,
      ),
      targetStorageAccountId: pulumi.decodeInput(
        map['targetStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
