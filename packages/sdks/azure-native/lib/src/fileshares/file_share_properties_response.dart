// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_protocol_properties_response.dart';
import 'private_endpoint_connection_response.dart';
import 'public_access_properties_response.dart';

/// File share properties
class const FileSharePropertiesResponse({
  /// The host name of the file share.
  required final pulumi.Input<String> hostName,

  /// Burst IOPS are extra buffer IOPS enabling you to consume more than your provisioned IOPS for a short period of time, depending on the burst credits available for your share.
  required final pulumi.Input<int> includedBurstIOPerSec,

  /// Max burst IOPS credits shows the maximum number of burst credits the share can have at the current IOPS provisioning level.
  required final pulumi.Input<double> maxBurstIOPerSecCredits,

  /// The storage media tier of the file share.
  final pulumi.Input<String?>? mediaTier,

  /// The name of the file share as seen by the end user when mounting the share, such as in a URI or UNC format in their operating system.
  final pulumi.Input<String?>? mountName,

  /// Protocol settings specific NFS.
  final pulumi.Input<NfsProtocolPropertiesResponse?>? nfsProtocolProperties,

  /// The list of associated private endpoint connections.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// The file sharing protocol for this file share.
  final pulumi.Input<String?>? protocol,

  /// The provisioned IO / sec of the share.
  final pulumi.Input<int?>? provisionedIOPerSec,

  /// A date/time value that specifies when the provisioned IOPS for the file share is permitted to be reduced.
  required final pulumi.Input<String> provisionedIOPerSecNextAllowedDowngrade,

  /// The provisioned storage size of the share in GiB (1 GiB is 1024^3 bytes or 1073741824 bytes). A component of the file share's bill is the provisioned storage, regardless of the amount of used storage.
  final pulumi.Input<int?>? provisionedStorageGiB,

  /// A date/time value that specifies when the provisioned storage for the file share is permitted to be reduced.
  required final pulumi.Input<String> provisionedStorageNextAllowedDowngrade,

  /// The provisioned throughput / sec of the share.
  final pulumi.Input<int?>? provisionedThroughputMiBPerSec,

  /// A date/time value that specifies when the provisioned throughput for the file share is permitted to be reduced.
  required final pulumi.Input<String> provisionedThroughputNextAllowedDowngrade,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// The set of properties for control public access.
  final pulumi.Input<PublicAccessPropertiesResponse?>? publicAccessProperties,

  /// Gets or sets allow or disallow public network access to azure managed file share
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The chosen redundancy level of the file share.
  final pulumi.Input<String?>? redundancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'includedBurstIOPerSec': includedBurstIOPerSec,
      'maxBurstIOPerSecCredits': maxBurstIOPerSecCredits,
      'mediaTier': ?mediaTier,
      'mountName': ?mountName,
      'nfsProtocolProperties':
          ?pulumi.Input.mapOptionalInputValue<
            NfsProtocolPropertiesResponse,
            Map<String, dynamic>
          >(nfsProtocolProperties, (value) => value.toMap()),
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
      'provisionedIOPerSec': ?provisionedIOPerSec,
      'provisionedIOPerSecNextAllowedDowngrade':
          provisionedIOPerSecNextAllowedDowngrade,
      'provisionedStorageGiB': ?provisionedStorageGiB,
      'provisionedStorageNextAllowedDowngrade':
          provisionedStorageNextAllowedDowngrade,
      'provisionedThroughputMiBPerSec': ?provisionedThroughputMiBPerSec,
      'provisionedThroughputNextAllowedDowngrade':
          provisionedThroughputNextAllowedDowngrade,
      'provisioningState': provisioningState,
      'publicAccessProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PublicAccessPropertiesResponse,
            Map<String, dynamic>
          >(publicAccessProperties, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'redundancy': ?redundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      includedBurstIOPerSec: pulumi.decodeInput(
        map['includedBurstIOPerSec'],
        pulumi.decodeInt,
      ),
      maxBurstIOPerSecCredits: pulumi.decodeInput(
        map['maxBurstIOPerSecCredits'],
        pulumi.decodeNumber,
      ),
      mediaTier: pulumi.decodeOptionalInput(
        map['mediaTier'],
        pulumi.decodeString,
      ),
      mountName: pulumi.decodeOptionalInput(
        map['mountName'],
        pulumi.decodeString,
      ),
      nfsProtocolProperties: pulumi.decodeOptionalObjectInput(
        map['nfsProtocolProperties'],
        NfsProtocolPropertiesResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      provisionedIOPerSec: pulumi.decodeOptionalInput(
        map['provisionedIOPerSec'],
        pulumi.decodeInt,
      ),
      provisionedIOPerSecNextAllowedDowngrade: pulumi.decodeInput(
        map['provisionedIOPerSecNextAllowedDowngrade'],
        pulumi.decodeString,
      ),
      provisionedStorageGiB: pulumi.decodeOptionalInput(
        map['provisionedStorageGiB'],
        pulumi.decodeInt,
      ),
      provisionedStorageNextAllowedDowngrade: pulumi.decodeInput(
        map['provisionedStorageNextAllowedDowngrade'],
        pulumi.decodeString,
      ),
      provisionedThroughputMiBPerSec: pulumi.decodeOptionalInput(
        map['provisionedThroughputMiBPerSec'],
        pulumi.decodeInt,
      ),
      provisionedThroughputNextAllowedDowngrade: pulumi.decodeInput(
        map['provisionedThroughputNextAllowedDowngrade'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicAccessProperties: pulumi.decodeOptionalObjectInput(
        map['publicAccessProperties'],
        PublicAccessPropertiesResponse.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      redundancy: pulumi.decodeOptionalInput(
        map['redundancy'],
        pulumi.decodeString,
      ),
    );
  }
}
