// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentWhatsappCredentials({
  /// The Meta auth code provided by the embedded signup flow.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? authCode,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// The Meta auth code provided by the embedded signup flow.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `authCode` or `authCodeWo` can only be set.
  final pulumi.Input<String?>? authCodeWo,

  /// Triggers update of `authCodeWo` write-only. Increment this value when an update to `authCodeWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? authCodeWoVersion,

  /// The Business Account ID to use for the phone number.
  required final pulumi.Input<String> businessAccountId,

  /// The Conversation Profile ID to use for the deployment.
  final pulumi.Input<String?>? conversationProfileId,

  /// The phone number to register with WhatsApp.
  required final pulumi.Input<String> phoneNumber,

  /// The 6-digit PIN created by the user for two-step verification.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? pin,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// The 6-digit PIN created by the user for two-step verification.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `pin` or `pinWo` can only be set.
  final pulumi.Input<String?>? pinWo,

  /// Triggers update of `pinWo` write-only. Increment this value when an update to `pinWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? pinWoVersion,

  /// The WhatsApp Business Account ID.
  required final pulumi.Input<String> wabaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCode': ?authCode,
      'authCodeWo': ?authCodeWo,
      'authCodeWoVersion': ?authCodeWoVersion,
      'businessAccountId': businessAccountId,
      'conversationProfileId': ?conversationProfileId,
      'phoneNumber': phoneNumber,
      'pin': ?pin,
      'pinWo': ?pinWo,
      'pinWoVersion': ?pinWoVersion,
      'wabaId': wabaId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCode: pulumi.decodeOptionalInput(
        map['authCode'],
        pulumi.decodeString,
      ),
      authCodeWo: pulumi.decodeOptionalInput(
        map['authCodeWo'],
        pulumi.decodeString,
      ),
      authCodeWoVersion: pulumi.decodeOptionalInput(
        map['authCodeWoVersion'],
        pulumi.decodeString,
      ),
      businessAccountId: pulumi.decodeInput(
        map['businessAccountId'],
        pulumi.decodeString,
      ),
      conversationProfileId: pulumi.decodeOptionalInput(
        map['conversationProfileId'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      pin: pulumi.decodeOptionalInput(map['pin'], pulumi.decodeString),
      pinWo: pulumi.decodeOptionalInput(map['pinWo'], pulumi.decodeString),
      pinWoVersion: pulumi.decodeOptionalInput(
        map['pinWoVersion'],
        pulumi.decodeString,
      ),
      wabaId: pulumi.decodeInput(map['wabaId'], pulumi.decodeString),
    );
  }
}
