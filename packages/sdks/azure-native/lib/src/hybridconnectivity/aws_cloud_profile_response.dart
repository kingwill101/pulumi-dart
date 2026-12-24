// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// cloud profile for AWS.
class AwsCloudProfileResponse {
  /// Account id for the AWS account.
  final pulumi.Input<String> accountId;

  /// List of AWS accounts which need to be excluded.
  final pulumi.Input<List<String>?>? excludedAccounts;

  /// Boolean value that indicates whether the account is organizational or not. True represents organization account, whereas false represents a single account.
  final pulumi.Input<bool?>? isOrganizationalAccount;

  /// Creates a new [AwsCloudProfileResponse].
  /// [accountId] Account id for the AWS account.
  /// [excludedAccounts] List of AWS accounts which need to be excluded.
  /// [isOrganizationalAccount] Boolean value that indicates whether the account is organizational or not. True represents organization account, whereas false represents a single account.
  new({
    required this.accountId,
    this.excludedAccounts,
    pulumi.Input<bool?>? isOrganizationalAccount,
  }) : isOrganizationalAccount =
           isOrganizationalAccount ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'excludedAccounts': ?excludedAccounts,
      'isOrganizationalAccount': ?isOrganizationalAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      excludedAccounts: pulumi.decodeOptionalInput(
        map['excludedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isOrganizationalAccount: pulumi.decodeOptionalInput(
        map['isOrganizationalAccount'],
        pulumi.decodeBool,
      ),
    );
  }
}
