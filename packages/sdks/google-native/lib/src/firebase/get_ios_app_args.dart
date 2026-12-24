// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_v1beta1_get_ios_app_args_doc}
/// Arguments for getIosApp.
/// {@endtemplate}
/// {@macro pulumi_firebase_v1beta1_get_ios_app_args_doc}
class const GetIosAppArgs({
  required final pulumi.Input<String> iosAppId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iosAppId': iosAppId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iosAppId: pulumi.decodeInput(map['iosAppId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
