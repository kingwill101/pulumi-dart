// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DeploymentTargets
class const DeploymentTargetsResponse({
  /// The filter type you want to apply on organizational units and accounts.
  final pulumi.Input<String?>? accountFilterType,

  /// AWS accounts that you want to create stack instances in the specified Region(s) for.
  final pulumi.Input<List<String>?>? accounts,

  /// Returns the value of the AccountsUrl property.
  final pulumi.Input<String?>? accountsUrl,

  /// The organization root ID or organizational unit (OU) IDs to which StackSets deploys.
  final pulumi.Input<List<String>?>? organizationalUnitIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountFilterType': ?accountFilterType,
      'accounts': ?accounts,
      'accountsUrl': ?accountsUrl,
      'organizationalUnitIds': ?organizationalUnitIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountFilterType: pulumi.decodeOptionalInput(
        map['accountFilterType'],
        pulumi.decodeString,
      ),
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      accountsUrl: pulumi.decodeOptionalInput(
        map['accountsUrl'],
        pulumi.decodeString,
      ),
      organizationalUnitIds: pulumi.decodeOptionalInput(
        map['organizationalUnitIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
