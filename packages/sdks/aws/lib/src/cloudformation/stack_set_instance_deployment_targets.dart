// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackSetInstanceDeploymentTargets({
  /// Limit deployment targets to individual accounts or include additional accounts with provided OUs. Valid values: `INTERSECTION`, `DIFFERENCE`, `UNION`, `NONE`.
  final pulumi.Input<String?>? accountFilterType,

  /// List of accounts to deploy stack set updates.
  final pulumi.Input<List<String>?>? accounts,

  /// S3 URL of the file containing the list of accounts.
  final pulumi.Input<String?>? accountsUrl,

  /// Organization root ID or organizational unit (OU) IDs to which StackSets deploys.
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
