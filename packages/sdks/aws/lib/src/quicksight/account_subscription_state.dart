// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccountSubscription resources.
class const AccountSubscriptionState({
  /// Name of your Amazon QuickSight account. This name is unique over all of AWS, and it appears only when users sign in.
  final pulumi.Input<String?>? accountName,

  /// Status of the Amazon QuickSight account's subscription.
  final pulumi.Input<String?>? accountSubscriptionStatus,

  /// Name of your Active Directory. This field is required if `ACTIVE_DIRECTORY` is the selected authentication method of the new Amazon QuickSight account.
  final pulumi.Input<String?>? activeDirectoryName,

  /// Admin group associated with your Active Directory or IAM Identity Center account. Either this field or `adminProGroup` is required if `ACTIVE_DIRECTORY` or `IAM_IDENTITY_CENTER` is the selected authentication method of the new Amazon QuickSight account.
  final pulumi.Input<List<String>?>? adminGroups,

  /// Admin PRO group associated with your Active Directory or IAM Identity Center account. Either this field or `adminGroup` is required if `ACTIVE_DIRECTORY` or `IAM_IDENTITY_CENTER` is the selected authentication method of the new Amazon QuickSight account.
  final pulumi.Input<List<String>?>? adminProGroups,

  /// Method that you want to use to authenticate your Amazon QuickSight account. Currently, the valid values for this parameter are `IAM_AND_QUICKSIGHT`, `IAM_ONLY`, `IAM_IDENTITY_CENTER`, and `ACTIVE_DIRECTORY`.
  final pulumi.Input<String?>? authenticationMethod,

  /// Author group associated with your Active Directory or IAM Identity Center account.
  final pulumi.Input<List<String>?>? authorGroups,

  /// Author PRO group associated with your Active Directory or IAM Identity Center account.
  final pulumi.Input<List<String>?>? authorProGroups,

  /// AWS account ID. Defaults to automatically determined account ID of the Pulumi AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// 10-digit phone number for the author of the Amazon QuickSight account to use for future communications. This field is required if `ENTERPRISE_AND_Q` is the selected edition of the new Amazon QuickSight account.
  final pulumi.Input<String?>? contactNumber,

  /// Active Directory ID that is associated with your Amazon QuickSight account.
  final pulumi.Input<String?>? directoryId,

  /// Edition of Amazon QuickSight that you want your account to have. Currently, you can choose from `STANDARD`, `ENTERPRISE` or `ENTERPRISE_AND_Q`.
  final pulumi.Input<String?>? edition,

  /// Email address of the author of the Amazon QuickSight account to use for future communications. This field is required if `ENTERPRISE_AND_Q` is the selected edition of the new Amazon QuickSight account.
  final pulumi.Input<String?>? emailAddress,

  /// First name of the author of the Amazon QuickSight account to use for future communications. This field is required if `ENTERPRISE_AND_Q` is the selected edition of the new Amazon QuickSight account.
  final pulumi.Input<String?>? firstName,

  /// ARN for the IAM Identity Center instance.
  final pulumi.Input<String?>? iamIdentityCenterInstanceArn,

  /// Last name of the author of the Amazon QuickSight account to use for future communications. This field is required if `ENTERPRISE_AND_Q` is the selected edition of the new Amazon QuickSight account.
  final pulumi.Input<String?>? lastName,

  /// Email address that you want Amazon QuickSight to send notifications to regarding your Amazon QuickSight account or Amazon QuickSight subscription.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? notificationEmail,

  /// Reader group associated with your Active Directory or IAM Identity Center account.
  final pulumi.Input<List<String>?>? readerGroups,

  /// Reader PRO group associated with your Active Directory or IAM Identity Center account.
  final pulumi.Input<List<String>?>? readerProGroups,

  /// Realm of the Active Directory that is associated with your Amazon QuickSight account. This field is required if `ACTIVE_DIRECTORY` is the selected authentication method of the new Amazon QuickSight account.
  final pulumi.Input<String?>? realm,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'accountSubscriptionStatus': ?accountSubscriptionStatus,
      'activeDirectoryName': ?activeDirectoryName,
      'adminGroups': ?adminGroups,
      'adminProGroups': ?adminProGroups,
      'authenticationMethod': ?authenticationMethod,
      'authorGroups': ?authorGroups,
      'authorProGroups': ?authorProGroups,
      'awsAccountId': ?awsAccountId,
      'contactNumber': ?contactNumber,
      'directoryId': ?directoryId,
      'edition': ?edition,
      'emailAddress': ?emailAddress,
      'firstName': ?firstName,
      'iamIdentityCenterInstanceArn': ?iamIdentityCenterInstanceArn,
      'lastName': ?lastName,
      'notificationEmail': ?notificationEmail,
      'readerGroups': ?readerGroups,
      'readerProGroups': ?readerProGroups,
      'realm': ?realm,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      accountSubscriptionStatus: pulumi.decodeOptionalInput(
        map['accountSubscriptionStatus'],
        pulumi.decodeString,
      ),
      activeDirectoryName: pulumi.decodeOptionalInput(
        map['activeDirectoryName'],
        pulumi.decodeString,
      ),
      adminGroups: pulumi.decodeOptionalInput(
        map['adminGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      adminProGroups: pulumi.decodeOptionalInput(
        map['adminProGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationMethod: pulumi.decodeOptionalInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      authorGroups: pulumi.decodeOptionalInput(
        map['authorGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorProGroups: pulumi.decodeOptionalInput(
        map['authorProGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      contactNumber: pulumi.decodeOptionalInput(
        map['contactNumber'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      iamIdentityCenterInstanceArn: pulumi.decodeOptionalInput(
        map['iamIdentityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      notificationEmail: pulumi.decodeOptionalInput(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      readerGroups: pulumi.decodeOptionalInput(
        map['readerGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readerProGroups: pulumi.decodeOptionalInput(
        map['readerProGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      realm: pulumi.decodeOptionalInput(map['realm'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
