// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotificationChannelSensitiveLabels({
  /// An authorization token for a notification channel. Channel types that support this field include: slack
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? authToken,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// An authorization token for a notification channel. Channel types that support this field include: slack
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `authToken` or `authTokenWo` can only be set.
  final pulumi.Input<String?>? authTokenWo,

  /// Triggers update of `authTokenWo` write-only. Increment this value when an update to `authTokenWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? authTokenWoVersion,

  /// An password for a notification channel. Channel types that support this field include: webhookBasicauth
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// An password for a notification channel. Channel types that support this field include: webhookBasicauth
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `password` or `passwordWo` can only be set.
  final pulumi.Input<String?>? passwordWo,

  /// Triggers update of `passwordWo` write-only. Increment this value when an update to `passwordWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? passwordWoVersion,

  /// An servicekey token for a notification channel. Channel types that support this field include: pagerduty
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? serviceKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// An servicekey token for a notification channel. Channel types that support this field include: pagerduty
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `serviceKey` or `serviceKeyWo` can only be set.
  final pulumi.Input<String?>? serviceKeyWo,

  /// Triggers update of `serviceKeyWo` write-only. Increment this value when an update to `serviceKeyWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? serviceKeyWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authToken': ?authToken,
      'authTokenWo': ?authTokenWo,
      'authTokenWoVersion': ?authTokenWoVersion,
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'serviceKey': ?serviceKey,
      'serviceKeyWo': ?serviceKeyWo,
      'serviceKeyWoVersion': ?serviceKeyWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authToken: pulumi.decodeOptionalInput(
        map['authToken'],
        pulumi.decodeString,
      ),
      authTokenWo: pulumi.decodeOptionalInput(
        map['authTokenWo'],
        pulumi.decodeString,
      ),
      authTokenWoVersion: pulumi.decodeOptionalInput(
        map['authTokenWoVersion'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeString,
      ),
      serviceKey: pulumi.decodeOptionalInput(
        map['serviceKey'],
        pulumi.decodeString,
      ),
      serviceKeyWo: pulumi.decodeOptionalInput(
        map['serviceKeyWo'],
        pulumi.decodeString,
      ),
      serviceKeyWoVersion: pulumi.decodeOptionalInput(
        map['serviceKeyWoVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
