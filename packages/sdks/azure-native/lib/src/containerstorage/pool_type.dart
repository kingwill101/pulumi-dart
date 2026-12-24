// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_disk.dart';
import 'elastic_san.dart';
import 'ephemeral_disk.dart';

/// Type of the Pool: ephemeralDisk, azureDisk, or elasticsan
class const PoolType({
  /// Disk Pool Properties
  final pulumi.Input<AzureDisk?>? azureDisk,

  /// Elastic San Pool Properties
  final pulumi.Input<ElasticSan?>? elasticSan,

  /// Ephemeral Pool Properties
  final pulumi.Input<EphemeralDisk?>? ephemeralDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDisk':
          ?pulumi.Input.mapOptionalInputValue<AzureDisk, Map<String, dynamic>>(
            azureDisk,
            (value) => value.toMap(),
          ),
      'elasticSan':
          ?pulumi.Input.mapOptionalInputValue<ElasticSan, Map<String, dynamic>>(
            elasticSan,
            (value) => value.toMap(),
          ),
      'ephemeralDisk':
          ?pulumi.Input.mapOptionalInputValue<
            EphemeralDisk,
            Map<String, dynamic>
          >(ephemeralDisk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDisk: pulumi.decodeOptionalObjectInput(
        map['azureDisk'],
        AzureDisk.fromMap,
      ),
      elasticSan: pulumi.decodeOptionalObjectInput(
        map['elasticSan'],
        ElasticSan.fromMap,
      ),
      ephemeralDisk: pulumi.decodeOptionalObjectInput(
        map['ephemeralDisk'],
        EphemeralDisk.fromMap,
      ),
    );
  }
}
