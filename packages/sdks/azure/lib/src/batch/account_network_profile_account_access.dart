// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_network_profile_account_access_ip_rule.dart';

class const AccountNetworkProfileAccountAccess({
  /// Specifies the default action for the account access. Possible values are `Allow` and `Deny`. Defaults to `Deny`.
  final pulumi.Input<String?>? defaultAction,

  /// One or more `ipRule` blocks as defined below.
  final pulumi.Input<List<AccountNetworkProfileAccountAccessIpRule>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountNetworkProfileAccountAccessIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountNetworkProfileAccountAccessIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountNetworkProfileAccountAccessIpRule.fromMap,
        ),
      ),
    );
  }
}
