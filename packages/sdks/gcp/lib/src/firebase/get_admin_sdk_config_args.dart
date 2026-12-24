// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_get_admin_sdk_config_get_admin_sdk_config_args_doc}
/// Arguments for getAdminSdkConfig.
/// {@endtemplate}
/// {@macro pulumi_firebase_get_admin_sdk_config_get_admin_sdk_config_args_doc}
class const GetAdminSdkConfigArgs({
  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
