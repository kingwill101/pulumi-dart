// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// A map that contains user attributes and attribute values to be set for the user.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// A map of custom key-value pairs that you can provide as input for any custom workflows that user creation triggers. Amazon Cognito does not store the `clientMetadata` value. This data is available only to Lambda triggers that are assigned to a user pool to support custom workflows. If your user pool configuration does not include triggers, the ClientMetadata parameter serves no purpose. For more information, see [Customizing User Pool Workflows with Lambda Triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-identity-pools-working-with-aws-lambda-triggers.html).
  final pulumi.Input<Map<String, String>?>? clientMetadata,
  final pulumi.Input<String?>? creationDate,

  /// A list of mediums to the welcome message will be sent through. Allowed values are `EMAIL` and `SMS`. If it's provided, make sure you have also specified `email` attribute for the `EMAIL` medium and `phoneNumber` for the `SMS`. More than one value can be specified. Amazon Cognito does not store the `desiredDeliveryMediums` value. Defaults to `["SMS"]`.
  final pulumi.Input<List<String>?>? desiredDeliveryMediums,

  /// Specifies whether the user should be enabled after creation. The welcome message will be sent regardless of the `enabled` value. The behavior can be changed with `messageAction` argument. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// If this parameter is set to True and the `phoneNumber` or `email` address specified in the `attributes` parameter already exists as an alias with a different user, Amazon Cognito will migrate the alias from the previous user to the newly created user. The previous user will no longer be able to log in using that alias. Amazon Cognito does not store the `forceAliasCreation` value. Defaults to `false`.
  final pulumi.Input<bool?>? forceAliasCreation,
  final pulumi.Input<String?>? lastModifiedDate,

  /// Set to `RESEND` to resend the invitation message to a user that already exists and reset the expiration limit on the user's account. Set to `SUPPRESS` to suppress sending the message. Only one value can be specified. Amazon Cognito does not store the `messageAction` value.
  final pulumi.Input<String?>? messageAction,
  final pulumi.Input<List<String>?>? mfaSettingLists,

  /// The user's permanent password. This password must conform to the password policy specified by user pool the user belongs to. The welcome message always contains only `temporaryPassword` value. You can suppress sending the welcome message with the `messageAction` argument. Amazon Cognito does not store the `password` value. Conflicts with `temporaryPassword`.
  final pulumi.Input<String?>? password,
  final pulumi.Input<String?>? preferredMfaSetting,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// current user status.
  final pulumi.Input<String?>? status,

  /// unique user ID that is never reassignable to another user.
  final pulumi.Input<String?>? sub,

  /// The user's temporary password. Conflicts with `password`.
  final pulumi.Input<String?>? temporaryPassword,

  /// The user pool ID for the user pool where the user will be created.
  final pulumi.Input<String?>? userPoolId,

  /// The username for the user. Must be unique within the user pool. Must be a UTF-8 string between 1 and 128 characters. After the user is created, the username cannot be changed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? username,

  /// The user's validation data. This is an array of name-value pairs that contain user attributes and attribute values that you can use for custom validation, such as restricting the types of user accounts that can be registered. Amazon Cognito does not store the `validationData` value. For more information, see [Customizing User Pool Workflows with Lambda Triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-identity-pools-working-with-aws-lambda-triggers.html).
  ///
  /// &gt; **NOTE:** Clearing `password` or `temporaryPassword` does not reset user's password in Cognito.
  final pulumi.Input<Map<String, String>?>? validationData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'clientMetadata': ?clientMetadata,
      'creationDate': ?creationDate,
      'desiredDeliveryMediums': ?desiredDeliveryMediums,
      'enabled': ?enabled,
      'forceAliasCreation': ?forceAliasCreation,
      'lastModifiedDate': ?lastModifiedDate,
      'messageAction': ?messageAction,
      'mfaSettingLists': ?mfaSettingLists,
      'password': ?password,
      'preferredMfaSetting': ?preferredMfaSetting,
      'region': ?region,
      'status': ?status,
      'sub': ?sub,
      'temporaryPassword': ?temporaryPassword,
      'userPoolId': ?userPoolId,
      'username': ?username,
      'validationData': ?validationData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      clientMetadata: pulumi.decodeOptionalInput(
        map['clientMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      desiredDeliveryMediums: pulumi.decodeOptionalInput(
        map['desiredDeliveryMediums'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      forceAliasCreation: pulumi.decodeOptionalInput(
        map['forceAliasCreation'],
        pulumi.decodeBool,
      ),
      lastModifiedDate: pulumi.decodeOptionalInput(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      messageAction: pulumi.decodeOptionalInput(
        map['messageAction'],
        pulumi.decodeString,
      ),
      mfaSettingLists: pulumi.decodeOptionalInput(
        map['mfaSettingLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      preferredMfaSetting: pulumi.decodeOptionalInput(
        map['preferredMfaSetting'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      sub: pulumi.decodeOptionalInput(map['sub'], pulumi.decodeString),
      temporaryPassword: pulumi.decodeOptionalInput(
        map['temporaryPassword'],
        pulumi.decodeString,
      ),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      validationData: pulumi.decodeOptionalInput(
        map['validationData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
