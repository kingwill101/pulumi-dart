// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GalleryApplicationVersionTargetRegion({
  /// Specifies whether this Gallery Application Version should be excluded from the `latest` filter. If set to `true`, this Gallery Application Version won't be returned for the `latest` version. Defaults to `false`.
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The Azure Region in which the Gallery Application Version exists.
  required final pulumi.Input<String> name,

  /// The number of replicas of the Gallery Application Version to be created per region. Possible values are between `1` and `10`.
  required final pulumi.Input<int> regionalReplicaCount,

  /// The storage account type for the Gallery Application Version. Possible values are `Standard_LRS`, `Premium_LRS` and `Standard_ZRS`. Defaults to `Standard_LRS`.
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeFromLatest': ?excludeFromLatest,
      'name': name,
      'regionalReplicaCount': regionalReplicaCount,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regionalReplicaCount: pulumi.decodeInput(
        map['regionalReplicaCount'],
        pulumi.decodeInt,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
