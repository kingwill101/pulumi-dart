// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The StorageAdapter physical nodes of a cluster.
class const StorageAdapterIPInfoResponse({
  /// The IPv4 address assigned to each storage adapter physical node on your Azure Stack HCI cluster.
  final pulumi.Input<String?>? ipv4Address,

  /// storage adapter physical node name.
  final pulumi.Input<String?>? physicalNode,

  /// The SubnetMask address assigned to each storage adapter physical node on your Azure Stack HCI cluster.
  final pulumi.Input<String?>? subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4Address': ?ipv4Address,
      'physicalNode': ?physicalNode,
      'subnetMask': ?subnetMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      physicalNode: pulumi.decodeOptionalInput(
        map['physicalNode'],
        pulumi.decodeString,
      ),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
    );
  }
}
