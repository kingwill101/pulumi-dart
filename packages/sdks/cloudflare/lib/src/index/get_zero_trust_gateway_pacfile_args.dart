// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_gateway_pacfile_get_zero_trust_gateway_pacfile_args_doc}
/// Arguments for getZeroTrustGatewayPacfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_gateway_pacfile_get_zero_trust_gateway_pacfile_args_doc}
class const GetZeroTrustGatewayPacfileArgs({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> pacfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'pacfileId': pacfileId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      pacfileId: pulumi.decodeInput(map['pacfileId'], pulumi.decodeString),
    );
  }
}
