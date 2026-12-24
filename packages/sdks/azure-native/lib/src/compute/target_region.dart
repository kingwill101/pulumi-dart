// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_replica_set.dart';
import 'encryption_images.dart';

/// Describes the target region information.
class const TargetRegion({
  /// List of storage sku with replica count to create direct drive replicas.
  final pulumi.Input<List<AdditionalReplicaSet>?>? additionalReplicaSets,

  /// Optional. Allows users to provide customer managed keys for encrypting the OS and data disks in the gallery artifact.
  final pulumi.Input<EncryptionImages?>? encryption,

  /// Contains the flag setting to hide an image when users specify version='latest'
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The name of the region.
  required final pulumi.Input<String> name,

  /// The number of replicas of the Image Version to be created per region. This property is updatable.
  final pulumi.Input<int?>? regionalReplicaCount,

  /// Specifies the storage account type to be used to store the image. This property is not updatable.
  final pulumi.Input<dynamic>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalReplicaSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdditionalReplicaSet>,
            List<Map<String, dynamic>>
          >(
            additionalReplicaSets,
            (value) =>
                pulumi.Input.encodeList<
                  AdditionalReplicaSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionImages,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'excludeFromLatest': ?excludeFromLatest,
      'name': name,
      'regionalReplicaCount': ?regionalReplicaCount,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalReplicaSets: pulumi.decodeOptionalInput(
        map['additionalReplicaSets'],
        (value) => pulumi.decodeObjectList(value, AdditionalReplicaSet.fromMap),
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionImages.fromMap,
      ),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regionalReplicaCount: pulumi.decodeOptionalInput(
        map['regionalReplicaCount'],
        pulumi.decodeInt,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        (value) => value,
      ),
    );
  }
}
