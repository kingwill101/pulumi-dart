// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReplicaSet resources.
class const ReplicaSetState({
  /// A list of subnet IP addresses for the domain controllers in this Replica Set, typically two.
  final pulumi.Input<List<String>?>? domainControllerIpAddresses,

  /// The ID of the Domain Service for which to create this Replica Set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainServiceId,

  /// The publicly routable IP address for the domain controllers in this Replica Set.
  final pulumi.Input<String?>? externalAccessIpAddress,

  /// The Azure location where this Replica Set should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The current service status for the replica set.
  final pulumi.Input<String?>? serviceStatus,

  /// The ID of the subnet in which to place this Replica Set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControllerIpAddresses': ?domainControllerIpAddresses,
      'domainServiceId': ?domainServiceId,
      'externalAccessIpAddress': ?externalAccessIpAddress,
      'location': ?location,
      'serviceStatus': ?serviceStatus,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControllerIpAddresses: pulumi.decodeOptionalInput(
        map['domainControllerIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainServiceId: pulumi.decodeOptionalInput(
        map['domainServiceId'],
        pulumi.decodeString,
      ),
      externalAccessIpAddress: pulumi.decodeOptionalInput(
        map['externalAccessIpAddress'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      serviceStatus: pulumi.decodeOptionalInput(
        map['serviceStatus'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
