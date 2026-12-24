// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_get_web_app_config_get_web_app_config_args_doc}
/// Arguments for getWebAppConfig.
/// {@endtemplate}
/// {@macro pulumi_firebase_get_web_app_config_get_web_app_config_args_doc}
class const GetWebAppConfigArgs({
  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// the id of the firebase web app
  ///
  /// - - -
  required final pulumi.Input<String> webAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'webAppId': webAppId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      webAppId: pulumi.decodeInput(map['webAppId'], pulumi.decodeString),
    );
  }
}
