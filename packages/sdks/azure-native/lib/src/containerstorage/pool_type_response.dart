// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_disk_response.dart';
import 'elastic_san_response.dart';
import 'ephemeral_disk_response.dart';

/// Type of the Pool: ephemeralDisk, azureDisk, or elasticsan
class const PoolTypeResponse({
  /// Disk Pool Properties
  final pulumi.Input<AzureDiskResponse?>? azureDisk,

  /// Elastic San Pool Properties
  final pulumi.Input<ElasticSanResponse?>? elasticSan,

  /// Ephemeral Pool Properties
  final pulumi.Input<EphemeralDiskResponse?>? ephemeralDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDisk':
          ?pulumi.Input.mapOptionalInputValue<
            AzureDiskResponse,
            Map<String, dynamic>
          >(azureDisk, (value) => value.toMap()),
      'elasticSan':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSanResponse,
            Map<String, dynamic>
          >(elasticSan, (value) => value.toMap()),
      'ephemeralDisk':
          ?pulumi.Input.mapOptionalInputValue<
            EphemeralDiskResponse,
            Map<String, dynamic>
          >(ephemeralDisk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDisk: pulumi.decodeOptionalObjectInput(
        map['azureDisk'],
        AzureDiskResponse.fromMap,
      ),
      elasticSan: pulumi.decodeOptionalObjectInput(
        map['elasticSan'],
        ElasticSanResponse.fromMap,
      ),
      ephemeralDisk: pulumi.decodeOptionalObjectInput(
        map['ephemeralDisk'],
        EphemeralDiskResponse.fromMap,
      ),
    );
  }
}
