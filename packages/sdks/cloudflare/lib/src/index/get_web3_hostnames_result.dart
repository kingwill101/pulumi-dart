// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWeb3HostnamesResult({
  required final pulumi.Input<String> createdOn,

  /// Specify an optional description of the hostname.
  required final pulumi.Input<String> description,

  /// Specify the DNSLink value used if the target is ipfs.
  required final pulumi.Input<String> dnslink,

  /// Specify the identifier of the hostname.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedOn,

  /// Specify the hostname that points to the target gateway via CNAME.
  required final pulumi.Input<String> name,

  /// Specifies the status of the hostname's activation.
  /// Available values: "active", "pending", "deleting", "error".
  required final pulumi.Input<String> status,

  /// Specify the target gateway of the hostname.
  /// Available values: "ethereum", "ipfs", "ipfs*universal*path".
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'dnslink': dnslink,
      'id': id,
      'modifiedOn': modifiedOn,
      'name': name,
      'status': status,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dnslink: pulumi.decodeInput(map['dnslink'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
