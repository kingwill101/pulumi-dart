// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// ARN of the AppStream user.
  final pulumi.Input<String?>? arn,

  /// Authentication type for the user. You must specify USERPOOL. Valid values: `API`, `SAML`, `USERPOOL`
  final pulumi.Input<String?>? authenticationType,

  /// Date and time, in UTC and extended RFC 3339 format, when the user was created.
  final pulumi.Input<String?>? createdTime,

  /// Whether the user in the user pool is enabled.
  final pulumi.Input<bool?>? enabled,

  /// First name, or given name, of the user.
  final pulumi.Input<String?>? firstName,

  /// Last name, or surname, of the user.
  final pulumi.Input<String?>? lastName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Send an email notification.
  final pulumi.Input<bool?>? sendEmailNotification,

  /// Email address of the user.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authenticationType': ?authenticationType,
      'createdTime': ?createdTime,
      'enabled': ?enabled,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'region': ?region,
      'sendEmailNotification': ?sendEmailNotification,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sendEmailNotification: pulumi.decodeOptionalInput(
        map['sendEmailNotification'],
        pulumi.decodeBool,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
