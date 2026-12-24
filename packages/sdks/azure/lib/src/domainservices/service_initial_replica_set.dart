// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceInitialReplicaSet({
  /// A list of subnet IP addresses for the domain controllers in the initial replica set, typically two.
  final pulumi.Input<List<String>?>? domainControllerIpAddresses,

  /// The publicly routable IP address for the domain controllers in the initial replica set.
  final pulumi.Input<String?>? externalAccessIpAddress,

  /// A unique ID for the replica set.
  final pulumi.Input<String?>? id,

  /// The Azure location where the Domain Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The current service status for the initial replica set.
  final pulumi.Input<String?>? serviceStatus,

  /// The ID of the subnet in which to place the initial replica set. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControllerIpAddresses': ?domainControllerIpAddresses,
      'externalAccessIpAddress': ?externalAccessIpAddress,
      'id': ?id,
      'location': ?location,
      'serviceStatus': ?serviceStatus,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControllerIpAddresses: pulumi.decodeOptionalInput(
        map['domainControllerIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalAccessIpAddress: pulumi.decodeOptionalInput(
        map['externalAccessIpAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      serviceStatus: pulumi.decodeOptionalInput(
        map['serviceStatus'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
