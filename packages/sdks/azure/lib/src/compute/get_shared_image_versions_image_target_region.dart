// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSharedImageVersionsImageTargetRegion({
  /// The Azure Region in which this Image Version exists.
  required final pulumi.Input<String> name,

  /// The number of replicas of the Image Version to be created per region.
  required final pulumi.Input<int> regionalReplicaCount,

  /// The storage account type for the image version.
  required final pulumi.Input<String> storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'regionalReplicaCount': regionalReplicaCount,
      'storageAccountType': storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regionalReplicaCount: pulumi.decodeInput(
        map['regionalReplicaCount'],
        pulumi.decodeInt,
      ),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
