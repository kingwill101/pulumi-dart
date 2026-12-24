// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_legacy_flags_enterprise_zone_quota.dart';

class const AccountLegacyFlags({
  /// Enterprise zone quota for standard and enterprise accounts. Accounts without a quota have a maximum of 0.
  final pulumi.Input<AccountLegacyFlagsEnterpriseZoneQuota?>?
  enterpriseZoneQuota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterpriseZoneQuota':
          ?pulumi.Input.mapOptionalInputValue<
            AccountLegacyFlagsEnterpriseZoneQuota,
            Map<String, dynamic>
          >(enterpriseZoneQuota, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enterpriseZoneQuota: pulumi.decodeOptionalObjectInput(
        map['enterpriseZoneQuota'],
        AccountLegacyFlagsEnterpriseZoneQuota.fromMap,
      ),
    );
  }
}
