// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreeTierVirtualInstanceThreeTierConfigurationTransportCreateAndMount({
  /// The ID of the Resource Group of the transport File Share. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupId,

  /// The name of the Storage Account of the File Share. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupId': ?resourceGroupId,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupId: pulumi.decodeOptionalInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
