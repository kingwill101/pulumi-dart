// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterStorageAccount({
  /// Is this the Default Storage Account for the HDInsight Hadoop Cluster? Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** One of the `storageAccount` or `storageAccountGen2` blocks must be marked as the default.
  required final pulumi.Input<bool> isDefault,

  /// The Access Key which should be used to connect to the Storage Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountKey,

  /// The ID of the Storage Container. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When the `azure.storage.Container` resource is created with `storageAccountName`, this can be obtained from the `id` of the `azure.storage.Container` resource. When the `azure.storage.Container` resource is created with `storageAccountId`, please use `azure.storage.getContainers` data source to get the `dataPlaneId` of the `azure.storage.Container` resource for this field.
  required final pulumi.Input<String> storageContainerId,

  /// The ID of the Storage Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDefault': isDefault,
      'storageAccountKey': storageAccountKey,
      'storageContainerId': storageContainerId,
      'storageResourceId': ?storageResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      storageAccountKey: pulumi.decodeInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      storageResourceId: pulumi.decodeOptionalInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
