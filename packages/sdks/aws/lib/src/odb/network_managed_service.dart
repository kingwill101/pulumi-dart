// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_managed_service_cross_region_s3_restore_sources_access.dart';
import 'network_managed_service_kms_access.dart';
import 'network_managed_service_managed_s3_backup_access.dart';
import 'network_managed_service_s3_access.dart';
import 'network_managed_service_service_network_endpoint.dart';
import 'network_managed_service_sts_access.dart';
import 'network_managed_service_zero_etl_access.dart';

class const NetworkManagedService({
  /// List of regions enabled for cross-region restore in the ODB network.
  required final pulumi.Input<
    List<NetworkManagedServiceCrossRegionS3RestoreSourcesAccess>
  >
  crossRegionS3RestoreSourcesAccesses,

  /// Configuration for KMS access from the ODB network.
  required final pulumi.Input<List<NetworkManagedServiceKmsAccess>> kmsAccesses,

  /// Managed S3 backup access configuration. See `managedS3BackupAccess` Block below.
  required final pulumi.Input<List<NetworkManagedServiceManagedS3BackupAccess>>
  managedS3BackupAccesses,

  /// List of IPv4 CIDR ranges used by the managed services.
  required final pulumi.Input<List<String>> managedServiceIpv4Cidrs,

  /// ARN of the resource gateway.
  required final pulumi.Input<String> resourceGatewayArn,

  /// Configuration for Amazon S3 access from the ODB network.
  required final pulumi.Input<List<NetworkManagedServiceS3Access>> s3Accesses,

  /// ARN of the service network.
  required final pulumi.Input<String> serviceNetworkArn,

  /// Service network endpoint configuration. See `serviceNetworkEndpoint` Block below.
  required final pulumi.Input<List<NetworkManagedServiceServiceNetworkEndpoint>>
  serviceNetworkEndpoints,

  /// Configuration for STS access from the ODB network.
  required final pulumi.Input<List<NetworkManagedServiceStsAccess>> stsAccesses,

  /// Configuration for Zero-ETL access from the ODB network.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<NetworkManagedServiceZeroEtlAccess>>
  zeroEtlAccesses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossRegionS3RestoreSourcesAccesses':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceCrossRegionS3RestoreSourcesAccess>,
            List<Map<String, dynamic>>
          >(
            crossRegionS3RestoreSourcesAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceCrossRegionS3RestoreSourcesAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kmsAccesses':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceKmsAccess>,
            List<Map<String, dynamic>>
          >(
            kmsAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceKmsAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedS3BackupAccesses':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceManagedS3BackupAccess>,
            List<Map<String, dynamic>>
          >(
            managedS3BackupAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceManagedS3BackupAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedServiceIpv4Cidrs': managedServiceIpv4Cidrs,
      'resourceGatewayArn': resourceGatewayArn,
      's3Accesses':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceS3Access>,
            List<Map<String, dynamic>>
          >(
            s3Accesses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceS3Access,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceNetworkArn': serviceNetworkArn,
      'serviceNetworkEndpoints':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceServiceNetworkEndpoint>,
            List<Map<String, dynamic>>
          >(
            serviceNetworkEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceServiceNetworkEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stsAccesses':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceStsAccess>,
            List<Map<String, dynamic>>
          >(
            stsAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceStsAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zeroEtlAccesses':
          pulumi.Input.mapInputValue<
            List<NetworkManagedServiceZeroEtlAccess>,
            List<Map<String, dynamic>>
          >(
            zeroEtlAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedServiceZeroEtlAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossRegionS3RestoreSourcesAccesses: pulumi.decodeInput(
        map['crossRegionS3RestoreSourcesAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceCrossRegionS3RestoreSourcesAccess.fromMap,
        ),
      ),
      kmsAccesses: pulumi.decodeInput(
        map['kmsAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceKmsAccess.fromMap,
        ),
      ),
      managedS3BackupAccesses: pulumi.decodeInput(
        map['managedS3BackupAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceManagedS3BackupAccess.fromMap,
        ),
      ),
      managedServiceIpv4Cidrs: pulumi.decodeInput(
        map['managedServiceIpv4Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGatewayArn: pulumi.decodeInput(
        map['resourceGatewayArn'],
        pulumi.decodeString,
      ),
      s3Accesses: pulumi.decodeInput(
        map['s3Accesses'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceS3Access.fromMap,
        ),
      ),
      serviceNetworkArn: pulumi.decodeInput(
        map['serviceNetworkArn'],
        pulumi.decodeString,
      ),
      serviceNetworkEndpoints: pulumi.decodeInput(
        map['serviceNetworkEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceServiceNetworkEndpoint.fromMap,
        ),
      ),
      stsAccesses: pulumi.decodeInput(
        map['stsAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceStsAccess.fromMap,
        ),
      ),
      zeroEtlAccesses: pulumi.decodeInput(
        map['zeroEtlAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagedServiceZeroEtlAccess.fromMap,
        ),
      ),
    );
  }
}
