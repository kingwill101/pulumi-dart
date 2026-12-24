// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The PhysicalNodes of a cluster.
class const PhysicalNodesResponse({
  /// The IPv4 address assigned to each physical server on your Azure Stack HCI cluster.
  final pulumi.Input<String?>? ipv4Address,

  /// NETBIOS name of each physical server on your Azure Stack HCI cluster.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4Address': ?ipv4Address, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
