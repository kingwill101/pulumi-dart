// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceGroupCostManagementExportExportDataStorageLocation({
  /// The Resource Manager ID of the container where exports will be uploaded. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerId,

  /// The path of the directory where exports will be uploaded. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The Resource Manager ID of a Storage Container is exposed via the `resourceManagerId` attribute of the `azure.storage.Container` resource.
  required final pulumi.Input<String> rootFolderPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerId': containerId,
      'rootFolderPath': rootFolderPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerId: pulumi.decodeInput(map['containerId'], pulumi.decodeString),
      rootFolderPath: pulumi.decodeInput(
        map['rootFolderPath'],
        pulumi.decodeString,
      ),
    );
  }
}
