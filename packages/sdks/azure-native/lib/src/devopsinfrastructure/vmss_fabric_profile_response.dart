// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_ops_azure_sku_response.dart';
import 'network_profile_response.dart';
import 'os_profile_response.dart';
import 'pool_image_response.dart';
import 'storage_profile_response.dart';

/// The agents will run on Virtual Machine Scale Sets.
class const VmssFabricProfileResponse({
  /// The VM images of the machines in the pool.
  required final pulumi.Input<List<PoolImageResponse>> images,

  /// Discriminator property for FabricProfile.
  /// Expected value is 'Vmss'.
  required final pulumi.Input<String> kind,

  /// The network profile of the machines in the pool.
  final pulumi.Input<NetworkProfileResponse?>? networkProfile,

  /// The OS profile of the machines in the pool.
  final pulumi.Input<OsProfileResponse?>? osProfile,

  /// The Azure SKU of the machines in the pool.
  required final pulumi.Input<DevOpsAzureSkuResponse> sku,

  /// The storage profile of the machines in the pool.
  final pulumi.Input<StorageProfileResponse?>? storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'images':
          pulumi.Input.mapInputValue<
            List<PoolImageResponse>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  PoolImageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfileResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OsProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'sku':
          pulumi.Input.mapInputValue<
            DevOpsAzureSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(value, PoolImageResponse.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfileResponse.fromMap,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], DevOpsAzureSkuResponse.fromMap),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
    );
  }
}
