// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_dns_zone_transfers_tsig_dns_zone_transfers_tsig_args_doc}
/// The set of arguments for DnsZoneTransfersTsig.
/// {@endtemplate}
/// {@macro pulumi_index_dns_zone_transfers_tsig_dns_zone_transfers_tsig_args_doc}
class const DnsZoneTransfersTsigArgs({
  required final pulumi.Input<String> accountId,

  /// TSIG algorithm.
  required final pulumi.Input<String> algo,

  /// TSIG key name.
  required final pulumi.Input<String> name,

  /// TSIG secret.
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'algo': algo,
      'name': name,
      'secret': secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      algo: pulumi.decodeInput(map['algo'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
