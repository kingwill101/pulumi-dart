// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_dns_zone_transfers_tsig_get_dns_zone_transfers_tsig_args_doc}
/// Arguments for getDnsZoneTransfersTsig.
/// {@endtemplate}
/// {@macro pulumi_index_get_dns_zone_transfers_tsig_get_dns_zone_transfers_tsig_args_doc}
class const GetDnsZoneTransfersTsigArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> tsigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'tsigId': tsigId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      tsigId: pulumi.decodeInput(map['tsigId'], pulumi.decodeString),
    );
  }
}
