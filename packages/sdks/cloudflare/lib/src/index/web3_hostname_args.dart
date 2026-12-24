// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_web3_hostname_web3_hostname_args_doc}
/// The set of arguments for Web3Hostname.
/// {@endtemplate}
/// {@macro pulumi_index_web3_hostname_web3_hostname_args_doc}
class const Web3HostnameArgs({
  /// Specify an optional description of the hostname.
  final pulumi.Input<String?>? description,

  /// Specify the DNSLink value used if the target is ipfs.
  final pulumi.Input<String?>? dnslink,

  /// Specify the hostname that points to the target gateway via CNAME.
  required final pulumi.Input<String> name,

  /// Specify the target gateway of the hostname.
  /// Available values: "ethereum", "ipfs", "ipfs*universal*path".
  required final pulumi.Input<String> target,

  /// Specify the identifier of the hostname.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dnslink': ?dnslink,
      'name': name,
      'target': target,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dnslink: pulumi.decodeOptionalInput(map['dnslink'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
