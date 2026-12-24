// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_v1beta1_get_web_app_args_doc}
/// Arguments for getWebApp.
/// {@endtemplate}
/// {@macro pulumi_firebase_v1beta1_get_web_app_args_doc}
class const GetWebAppArgs({
  final pulumi.Input<String?>? project,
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
