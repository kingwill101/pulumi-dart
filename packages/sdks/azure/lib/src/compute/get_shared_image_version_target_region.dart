// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSharedImageVersionTargetRegion({
  /// The name of the Image Version.
  ///
  /// &gt; **Note:** You may specify `latest` to obtain the latest version or `recent` to obtain the most recently updated version.
  ///
  /// &gt; **Note:** In 3.0, `latest` may return an image version with `excludeFromLatest` set to `true`. Starting from 4.0 onwards `latest` will not return image versions with `exludeFromLatest` set to `true`.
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
