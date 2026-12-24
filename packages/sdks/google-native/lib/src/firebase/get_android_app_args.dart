// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_v1beta1_get_android_app_args_doc}
/// Arguments for getAndroidApp.
/// {@endtemplate}
/// {@macro pulumi_firebase_v1beta1_get_android_app_args_doc}
class const GetAndroidAppArgs({
  required final pulumi.Input<String> androidAppId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'androidAppId': androidAppId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidAppId: pulumi.decodeInput(
        map['androidAppId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
