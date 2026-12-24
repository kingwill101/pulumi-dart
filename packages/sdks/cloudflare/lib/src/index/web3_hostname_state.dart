// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Web3Hostname resources.
class const Web3HostnameState({
  final pulumi.Input<String?>? createdOn,

  /// Specify an optional description of the hostname.
  final pulumi.Input<String?>? description,

  /// Specify the DNSLink value used if the target is ipfs.
  final pulumi.Input<String?>? dnslink,
  final pulumi.Input<String?>? modifiedOn,

  /// Specify the hostname that points to the target gateway via CNAME.
  final pulumi.Input<String?>? name,

  /// Specifies the status of the hostname's activation.
  /// Available values: "active", "pending", "deleting", "error".
  final pulumi.Input<String?>? status,

  /// Specify the target gateway of the hostname.
  /// Available values: "ethereum", "ipfs", "ipfs*universal*path".
  final pulumi.Input<String?>? target,

  /// Specify the identifier of the hostname.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'description': ?description,
      'dnslink': ?dnslink,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'status': ?status,
      'target': ?target,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dnslink: pulumi.decodeOptionalInput(map['dnslink'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
