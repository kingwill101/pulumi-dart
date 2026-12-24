// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_protocol_properties.dart';
import 'public_access_properties.dart';

/// File share properties
class const FileShareProperties({
  /// The storage media tier of the file share.
  final pulumi.Input<dynamic>? mediaTier,

  /// The name of the file share as seen by the end user when mounting the share, such as in a URI or UNC format in their operating system.
  final pulumi.Input<String?>? mountName,

  /// Protocol settings specific NFS.
  final pulumi.Input<NfsProtocolProperties?>? nfsProtocolProperties,

  /// The file sharing protocol for this file share.
  final pulumi.Input<dynamic>? protocol,

  /// The provisioned IO / sec of the share.
  final pulumi.Input<int?>? provisionedIOPerSec,

  /// The provisioned storage size of the share in GiB (1 GiB is 1024^3 bytes or 1073741824 bytes). A component of the file share's bill is the provisioned storage, regardless of the amount of used storage.
  final pulumi.Input<int?>? provisionedStorageGiB,

  /// The provisioned throughput / sec of the share.
  final pulumi.Input<int?>? provisionedThroughputMiBPerSec,

  /// The set of properties for control public access.
  final pulumi.Input<PublicAccessProperties?>? publicAccessProperties,

  /// Gets or sets allow or disallow public network access to azure managed file share
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The chosen redundancy level of the file share.
  final pulumi.Input<dynamic>? redundancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mediaTier': ?mediaTier,
      'mountName': ?mountName,
      'nfsProtocolProperties':
          ?pulumi.Input.mapOptionalInputValue<
            NfsProtocolProperties,
            Map<String, dynamic>
          >(nfsProtocolProperties, (value) => value.toMap()),
      'protocol': ?protocol,
      'provisionedIOPerSec': ?provisionedIOPerSec,
      'provisionedStorageGiB': ?provisionedStorageGiB,
      'provisionedThroughputMiBPerSec': ?provisionedThroughputMiBPerSec,
      'publicAccessProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PublicAccessProperties,
            Map<String, dynamic>
          >(publicAccessProperties, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'redundancy': ?redundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mediaTier: pulumi.decodeOptionalInput(map['mediaTier'], (value) => value),
      mountName: pulumi.decodeOptionalInput(
        map['mountName'],
        pulumi.decodeString,
      ),
      nfsProtocolProperties: pulumi.decodeOptionalObjectInput(
        map['nfsProtocolProperties'],
        NfsProtocolProperties.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      provisionedIOPerSec: pulumi.decodeOptionalInput(
        map['provisionedIOPerSec'],
        pulumi.decodeInt,
      ),
      provisionedStorageGiB: pulumi.decodeOptionalInput(
        map['provisionedStorageGiB'],
        pulumi.decodeInt,
      ),
      provisionedThroughputMiBPerSec: pulumi.decodeOptionalInput(
        map['provisionedThroughputMiBPerSec'],
        pulumi.decodeInt,
      ),
      publicAccessProperties: pulumi.decodeOptionalObjectInput(
        map['publicAccessProperties'],
        PublicAccessProperties.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      redundancy: pulumi.decodeOptionalInput(
        map['redundancy'],
        (value) => value,
      ),
    );
  }
}
