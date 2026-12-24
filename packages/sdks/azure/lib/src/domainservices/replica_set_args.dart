// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_domainservices_replica_set_replica_set_args_doc}
/// The set of arguments for ReplicaSet.
/// {@endtemplate}
/// {@macro pulumi_domainservices_replica_set_replica_set_args_doc}
class const ReplicaSetArgs({
  /// The ID of the Domain Service for which to create this Replica Set. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainServiceId,

  /// The Azure location where this Replica Set should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the subnet in which to place this Replica Set. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainServiceId': domainServiceId,
      'location': ?location,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainServiceId: pulumi.decodeInput(
        map['domainServiceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
