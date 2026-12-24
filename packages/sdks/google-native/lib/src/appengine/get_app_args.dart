// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appengine_v1_get_app_args_doc}
/// Arguments for getApp.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1_get_app_args_doc}
class const GetAppArgs({
  required final pulumi.Input<String> appId,
  final pulumi.Input<String?>? includeExtraData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'includeExtraData': ?includeExtraData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      includeExtraData: pulumi.decodeOptionalInput(
        map['includeExtraData'],
        pulumi.decodeString,
      ),
    );
  }
}
