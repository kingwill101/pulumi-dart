// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceReplicaSet({
  /// A list of subnet IP addresses for the domain controllers in the replica set, typically two.
  required final pulumi.Input<List<String>> domainControllerIpAddresses,

  /// The publicly routable IP address for the domain controllers in the replica set.
  required final pulumi.Input<String> externalAccessIpAddress,

  /// The ID of the Domain Service.
  required final pulumi.Input<String> id,

  /// The Azure location in which the replica set resides.
  required final pulumi.Input<String> location,

  /// The current service status for the replica set.
  required final pulumi.Input<String> serviceStatus,

  /// The ID of the subnet in which the replica set resides.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControllerIpAddresses': domainControllerIpAddresses,
      'externalAccessIpAddress': externalAccessIpAddress,
      'id': id,
      'location': location,
      'serviceStatus': serviceStatus,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControllerIpAddresses: pulumi.decodeInput(
        map['domainControllerIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalAccessIpAddress: pulumi.decodeInput(
        map['externalAccessIpAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      serviceStatus: pulumi.decodeInput(
        map['serviceStatus'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
