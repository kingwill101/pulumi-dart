// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNotificationChannelSensitiveLabel({
  /// An authorization token for a notification channel. Channel types that support this field include: slack
  required final pulumi.Input<String> authToken,

  /// An authorization token for a notification channel. Channel types that support this field include: slack
  required final pulumi.Input<String> authTokenWo,

  /// Triggers update of 'auth_token_wo' write-only. Increment this value when an update to 'auth_token_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> authTokenWoVersion,

  /// An password for a notification channel. Channel types that support this field include: webhook_basicauth
  required final pulumi.Input<String> password,

  /// An password for a notification channel. Channel types that support this field include: webhook_basicauth
  required final pulumi.Input<String> passwordWo,

  /// Triggers update of 'password_wo' write-only. Increment this value when an update to 'password_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> passwordWoVersion,

  /// An servicekey token for a notification channel. Channel types that support this field include: pagerduty
  required final pulumi.Input<String> serviceKey,

  /// An servicekey token for a notification channel. Channel types that support this field include: pagerduty
  required final pulumi.Input<String> serviceKeyWo,

  /// Triggers update of 'service_key_wo' write-only. Increment this value when an update to 'service_key_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> serviceKeyWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authToken': authToken,
      'authTokenWo': authTokenWo,
      'authTokenWoVersion': authTokenWoVersion,
      'password': password,
      'passwordWo': passwordWo,
      'passwordWoVersion': passwordWoVersion,
      'serviceKey': serviceKey,
      'serviceKeyWo': serviceKeyWo,
      'serviceKeyWoVersion': serviceKeyWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authToken: pulumi.decodeInput(map['authToken'], pulumi.decodeString),
      authTokenWo: pulumi.decodeInput(map['authTokenWo'], pulumi.decodeString),
      authTokenWoVersion: pulumi.decodeInput(
        map['authTokenWoVersion'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordWo: pulumi.decodeInput(map['passwordWo'], pulumi.decodeString),
      passwordWoVersion: pulumi.decodeInput(
        map['passwordWoVersion'],
        pulumi.decodeString,
      ),
      serviceKey: pulumi.decodeInput(map['serviceKey'], pulumi.decodeString),
      serviceKeyWo: pulumi.decodeInput(
        map['serviceKeyWo'],
        pulumi.decodeString,
      ),
      serviceKeyWoVersion: pulumi.decodeInput(
        map['serviceKeyWoVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
