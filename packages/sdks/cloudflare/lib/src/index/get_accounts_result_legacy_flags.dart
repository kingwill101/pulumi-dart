// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_accounts_result_legacy_flags_enterprise_zone_quota.dart';

class const GetAccountsResultLegacyFlags({
  /// Enterprise zone quota for standard and enterprise accounts. Accounts without a quota have a maximum of 0.
  required final pulumi.Input<GetAccountsResultLegacyFlagsEnterpriseZoneQuota>
  enterpriseZoneQuota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterpriseZoneQuota':
          pulumi.Input.mapInputValue<
            GetAccountsResultLegacyFlagsEnterpriseZoneQuota,
            Map<String, dynamic>
          >(enterpriseZoneQuota, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enterpriseZoneQuota: pulumi.decodeObjectInput(
        map['enterpriseZoneQuota'],
        GetAccountsResultLegacyFlagsEnterpriseZoneQuota.fromMap,
      ),
    );
  }
}
