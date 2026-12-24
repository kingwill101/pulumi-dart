// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterStorageAccountGen2({
  /// The ID of the Gen2 Filesystem. Changing this forces a new resource to be created.
  required final pulumi.Input<String> filesystemId,

  /// Is this the Default Storage Account for the HDInsight Hadoop Cluster? Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** One of the `storageAccount` or `storageAccountGen2` blocks must be marked as the default.
  required final pulumi.Input<bool> isDefault,

  /// The ID of Managed Identity to use for accessing the Gen2 filesystem. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This can be obtained from the `id` of the `azure.storage.Container` resource.
  required final pulumi.Input<String> managedIdentityResourceId,

  /// The ID of the Storage Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filesystemId': filesystemId,
      'isDefault': isDefault,
      'managedIdentityResourceId': managedIdentityResourceId,
      'storageResourceId': storageResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filesystemId: pulumi.decodeInput(
        map['filesystemId'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      managedIdentityResourceId: pulumi.decodeInput(
        map['managedIdentityResourceId'],
        pulumi.decodeString,
      ),
      storageResourceId: pulumi.decodeInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
