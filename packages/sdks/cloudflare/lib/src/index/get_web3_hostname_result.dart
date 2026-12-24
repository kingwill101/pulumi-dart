// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWeb3Hostname.
class const GetWeb3HostnameResult({
  final String? createdOn,

  /// Specify an optional description of the hostname.
  final String? description,

  /// Specify the DNSLink value used if the target is ipfs.
  final String? dnslink,

  /// Specify the identifier of the hostname.
  final String? id,

  /// Specify the identifier of the hostname.
  final String? identifier,
  final String? modifiedOn,

  /// Specify the hostname that points to the target gateway via CNAME.
  final String? name,

  /// Specifies the status of the hostname's activation.
  /// Available values: "active", "pending", "deleting", "error".
  final String? status,

  /// Specify the target gateway of the hostname.
  /// Available values: "ethereum", "ipfs", "ipfs*universal*path".
  final String? target,

  /// Specify the identifier of the hostname.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'description': ?description,
      'dnslink': ?dnslink,
      'id': ?id,
      'identifier': ?identifier,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'status': ?status,
      'target': ?target,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnslink: pulumi.decodeOptional(map['dnslink'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      target: pulumi.decodeOptional(map['target'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
