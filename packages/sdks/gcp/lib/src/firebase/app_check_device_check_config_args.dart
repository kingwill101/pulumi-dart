// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_app_check_device_check_config_app_check_device_check_config_args_doc}
/// The set of arguments for AppCheckDeviceCheckConfig.
/// {@endtemplate}
/// {@macro pulumi_firebase_app_check_device_check_config_app_check_device_check_config_args_doc}
class const AppCheckDeviceCheckConfigArgs({
  /// The ID of an
  /// [Apple App](https://firebase.google.com/docs/reference/firebase-management/rest/v1beta1/projects.iosApps#IosApp.FIELDS.app_id).
  required final pulumi.Input<String> appId,

  /// The key identifier of a private key enabled with DeviceCheck, created in your Apple Developer account.
  required final pulumi.Input<String> keyId,

  /// The contents of the private key (.p8) file associated with the key specified by keyId.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> privateKey,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the duration for which App Check tokens exchanged from DeviceCheck artifacts will be valid.
  /// If unset, a default value of 1 hour is assumed. Must be between 30 minutes and 7 days, inclusive.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? tokenTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'keyId': keyId,
      'privateKey': privateKey,
      'project': ?project,
      'tokenTtl': ?tokenTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tokenTtl: pulumi.decodeOptionalInput(
        map['tokenTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
