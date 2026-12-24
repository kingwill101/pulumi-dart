// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stores the origin cluster information associated to a cache.
class const OriginClusterInformationResponse({
  /// ONTAP Intercluster LIF IP addresses. One IP address per cluster node is required
  required final pulumi.Input<List<String>> peerAddresses,

  /// ONTAP cluster name of external cluster hosting the origin volume
  required final pulumi.Input<String> peerClusterName,

  /// External origin volume name associated to this cache
  required final pulumi.Input<String> peerVolumeName,

  /// External Vserver (SVM) name  name of the SVM hosting the origin volume
  required final pulumi.Input<String> peerVserverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peerAddresses': peerAddresses,
      'peerClusterName': peerClusterName,
      'peerVolumeName': peerVolumeName,
      'peerVserverName': peerVserverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peerAddresses: pulumi.decodeInput(
        map['peerAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerClusterName: pulumi.decodeInput(
        map['peerClusterName'],
        pulumi.decodeString,
      ),
      peerVolumeName: pulumi.decodeInput(
        map['peerVolumeName'],
        pulumi.decodeString,
      ),
      peerVserverName: pulumi.decodeInput(
        map['peerVserverName'],
        pulumi.decodeString,
      ),
    );
  }
}
