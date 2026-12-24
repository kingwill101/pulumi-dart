// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_ops_azure_sku.dart';
import 'network_profile.dart';
import 'os_profile.dart';
import 'pool_image.dart';
import 'storage_profile.dart';

/// The agents will run on Virtual Machine Scale Sets.
class const VmssFabricProfile({
  /// The VM images of the machines in the pool.
  required final pulumi.Input<List<PoolImage>> images,

  /// Discriminator property for FabricProfile.
  /// Expected value is 'Vmss'.
  required final pulumi.Input<String> kind,

  /// The network profile of the machines in the pool.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// The OS profile of the machines in the pool.
  final pulumi.Input<OsProfile?>? osProfile,

  /// The Azure SKU of the machines in the pool.
  required final pulumi.Input<DevOpsAzureSku> sku,

  /// The storage profile of the machines in the pool.
  final pulumi.Input<StorageProfile?>? storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'images':
          pulumi
              .Input.mapInputValue<List<PoolImage>, List<Map<String, dynamic>>>(
            images,
            (value) => pulumi.Input.encodeList<PoolImage, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'kind': kind,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<OsProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'sku': pulumi.Input.mapInputValue<DevOpsAzureSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(value, PoolImage.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfile.fromMap,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], DevOpsAzureSku.fromMap),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
    );
  }
}
