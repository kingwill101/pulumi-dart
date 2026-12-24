// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Google Kubernetes Engine (GKE) cluster master.
class const GKEMasterInfoResponseNetworkmanagementV1beta1({
  /// URI of a GKE cluster network.
  required final pulumi.Input<String> clusterNetworkUri,

  /// URI of a GKE cluster.
  required final pulumi.Input<String> clusterUri,

  /// External IP address of a GKE cluster master.
  required final pulumi.Input<String> externalIp,

  /// Internal IP address of a GKE cluster master.
  required final pulumi.Input<String> internalIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterNetworkUri': clusterNetworkUri,
      'clusterUri': clusterUri,
      'externalIp': externalIp,
      'internalIp': internalIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterNetworkUri: pulumi.decodeInput(
        map['clusterNetworkUri'],
        pulumi.decodeString,
      ),
      clusterUri: pulumi.decodeInput(map['clusterUri'], pulumi.decodeString),
      externalIp: pulumi.decodeInput(map['externalIp'], pulumi.decodeString),
      internalIp: pulumi.decodeInput(map['internalIp'], pulumi.decodeString),
    );
  }
}
