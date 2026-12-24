// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_get_apple_app_config_get_apple_app_config_args_doc}
/// Arguments for getAppleAppConfig.
/// {@endtemplate}
/// {@macro pulumi_firebase_get_apple_app_config_get_apple_app_config_args_doc}
class const GetAppleAppConfigArgs({
  /// The id of the Firebase iOS App.
  ///
  /// - - -
  required final pulumi.Input<String> appId,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appId': appId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
