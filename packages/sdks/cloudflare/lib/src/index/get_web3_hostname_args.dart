// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_web3_hostname_get_web3_hostname_args_doc}
/// Arguments for getWeb3Hostname.
/// {@endtemplate}
/// {@macro pulumi_index_get_web3_hostname_get_web3_hostname_args_doc}
class const GetWeb3HostnameArgs({
  /// Specify the identifier of the hostname.
  required final pulumi.Input<String> identifier,

  /// Specify the identifier of the hostname.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identifier': identifier, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
