// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_user_settings.dart';

/// Input properties used for looking up and filtering UserProfile resources.
class const UserProfileState({
  /// User profile ARN.
  final pulumi.Input<String?>? arn,

  /// The ID of the associated Domain.
  final pulumi.Input<String?>? domainId,

  /// The ID of the user's profile in the Amazon Elastic File System (EFS) volume.
  final pulumi.Input<String?>? homeEfsFileSystemUid,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A specifier for the type of value specified in `singleSignOnUserValue`. Currently, the only supported value is `UserName`. If the Domain's AuthMode is SSO, this field is required. If the Domain's AuthMode is not SSO, this field cannot be specified.
  final pulumi.Input<String?>? singleSignOnUserIdentifier,

  /// The username of the associated AWS Single Sign-On User for this User Profile. If the Domain's AuthMode is SSO, this field is required, and must match a valid username of a user in your directory. If the Domain's AuthMode is not SSO, this field cannot be specified.
  final pulumi.Input<String?>? singleSignOnUserValue,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The name for the User Profile.
  final pulumi.Input<String?>? userProfileName,

  /// The user settings. See User Settings below.
  final pulumi.Input<UserProfileUserSettings?>? userSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainId': ?domainId,
      'homeEfsFileSystemUid': ?homeEfsFileSystemUid,
      'region': ?region,
      'singleSignOnUserIdentifier': ?singleSignOnUserIdentifier,
      'singleSignOnUserValue': ?singleSignOnUserValue,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userProfileName': ?userProfileName,
      'userSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettings,
            Map<String, dynamic>
          >(userSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      homeEfsFileSystemUid: pulumi.decodeOptionalInput(
        map['homeEfsFileSystemUid'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      singleSignOnUserIdentifier: pulumi.decodeOptionalInput(
        map['singleSignOnUserIdentifier'],
        pulumi.decodeString,
      ),
      singleSignOnUserValue: pulumi.decodeOptionalInput(
        map['singleSignOnUserValue'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userProfileName: pulumi.decodeOptionalInput(
        map['userProfileName'],
        pulumi.decodeString,
      ),
      userSettings: pulumi.decodeOptionalObjectInput(
        map['userSettings'],
        UserProfileUserSettings.fromMap,
      ),
    );
  }
}
