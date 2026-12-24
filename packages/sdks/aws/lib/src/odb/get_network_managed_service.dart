// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_managed_service_cross_region_s3_restore_sources_access.dart';
import 'get_network_managed_service_kms_access.dart';
import 'get_network_managed_service_managed_s3_backup_access.dart';
import 'get_network_managed_service_s3_access.dart';
import 'get_network_managed_service_service_network_endpoint.dart';
import 'get_network_managed_service_sts_access.dart';
import 'get_network_managed_service_zero_tl_access.dart';

class const GetNetworkManagedService({
  /// Cross-region S3 restore sources access configuration. See `crossRegionS3RestoreSourcesAccess` Block below.
  required final pulumi.Input<
    List<GetNetworkManagedServiceCrossRegionS3RestoreSourcesAccess>
  >
  crossRegionS3RestoreSourcesAccesses,

  /// Amazon KMS access configuration. See `kmsAccess` Block below.
  required final pulumi.Input<List<GetNetworkManagedServiceKmsAccess>>
  kmsAccesses,

  /// Managed S3 backup access configuration. See `managedS3BackupAccess` Block below.
  required final pulumi.Input<
    List<GetNetworkManagedServiceManagedS3BackupAccess>
  >
  managedS3BackupAccesses,

  /// List of IPv4 CIDR ranges used by the managed services.
  required final pulumi.Input<List<String>> managedServiceIpv4Cidrs,

  /// ARN of the resource gateway.
  required final pulumi.Input<String> resourceGatewayArn,

  /// Amazon S3 access configuration. See `s3Access` Block below.
  required final pulumi.Input<List<GetNetworkManagedServiceS3Access>>
  s3Accesses,

  /// ARN of the service network.
  required final pulumi.Input<String> serviceNetworkArn,

  /// Service network endpoint configuration. See `serviceNetworkEndpoint` Block below.
  required final pulumi.Input<
    List<GetNetworkManagedServiceServiceNetworkEndpoint>
  >
  serviceNetworkEndpoints,

  /// Amazon STS access configuration. See `stsAccess` Block below.
  required final pulumi.Input<List<GetNetworkManagedServiceStsAccess>>
  stsAccesses,

  /// Zero-ETL access configuration. See `zeroTlAccess` Block below.
  required final pulumi.Input<List<GetNetworkManagedServiceZeroTlAccess>>
  zeroTlAccesses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossRegionS3RestoreSourcesAccesses':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceCrossRegionS3RestoreSourcesAccess>,
            List<Map<String, dynamic>>
          >(
            crossRegionS3RestoreSourcesAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceCrossRegionS3RestoreSourcesAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kmsAccesses':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceKmsAccess>,
            List<Map<String, dynamic>>
          >(
            kmsAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceKmsAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedS3BackupAccesses':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceManagedS3BackupAccess>,
            List<Map<String, dynamic>>
          >(
            managedS3BackupAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceManagedS3BackupAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedServiceIpv4Cidrs': managedServiceIpv4Cidrs,
      'resourceGatewayArn': resourceGatewayArn,
      's3Accesses':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceS3Access>,
            List<Map<String, dynamic>>
          >(
            s3Accesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceS3Access,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceNetworkArn': serviceNetworkArn,
      'serviceNetworkEndpoints':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceServiceNetworkEndpoint>,
            List<Map<String, dynamic>>
          >(
            serviceNetworkEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceServiceNetworkEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stsAccesses':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceStsAccess>,
            List<Map<String, dynamic>>
          >(
            stsAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceStsAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zeroTlAccesses':
          pulumi.Input.mapInputValue<
            List<GetNetworkManagedServiceZeroTlAccess>,
            List<Map<String, dynamic>>
          >(
            zeroTlAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkManagedServiceZeroTlAccess,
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
          GetNetworkManagedServiceCrossRegionS3RestoreSourcesAccess.fromMap,
        ),
      ),
      kmsAccesses: pulumi.decodeInput(
        map['kmsAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagedServiceKmsAccess.fromMap,
        ),
      ),
      managedS3BackupAccesses: pulumi.decodeInput(
        map['managedS3BackupAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagedServiceManagedS3BackupAccess.fromMap,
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
          GetNetworkManagedServiceS3Access.fromMap,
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
          GetNetworkManagedServiceServiceNetworkEndpoint.fromMap,
        ),
      ),
      stsAccesses: pulumi.decodeInput(
        map['stsAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagedServiceStsAccess.fromMap,
        ),
      ),
      zeroTlAccesses: pulumi.decodeInput(
        map['zeroTlAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagedServiceZeroTlAccess.fromMap,
        ),
      ),
    );
  }
}
