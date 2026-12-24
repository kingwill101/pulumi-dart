// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SharedImageVersionTargetRegion({
  /// The ID of the Disk Encryption Set to encrypt the Image Version in the target region. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// Specifies whether this Shared Image Version should be excluded when querying for the `latest` version. Defaults to `false`.
  final pulumi.Input<bool?>? excludeFromLatestEnabled,

  /// The Azure Region in which this Image Version should exist.
  required final pulumi.Input<String> name,

  /// The number of replicas of the Image Version to be created per region.
  required final pulumi.Input<int> regionalReplicaCount,

  /// The storage account type for the image version. Possible values are `Standard_LRS`, `Premium_LRS` and `Standard_ZRS`. Defaults to `Standard_LRS`. You can store all of your image version replicas in Zone Redundant Storage by specifying `Standard_ZRS`.
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'excludeFromLatestEnabled': ?excludeFromLatestEnabled,
      'name': name,
      'regionalReplicaCount': regionalReplicaCount,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      excludeFromLatestEnabled: pulumi.decodeOptionalInput(
        map['excludeFromLatestEnabled'],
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
