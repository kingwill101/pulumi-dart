// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_dns_zone_transfers_acl_get_dns_zone_transfers_acl_args_doc}
/// Arguments for getDnsZoneTransfersAcl.
/// {@endtemplate}
/// {@macro pulumi_index_get_dns_zone_transfers_acl_get_dns_zone_transfers_acl_args_doc}
class const GetDnsZoneTransfersAclArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> aclId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'aclId': aclId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      aclId: pulumi.decodeInput(map['aclId'], pulumi.decodeString),
    );
  }
}
