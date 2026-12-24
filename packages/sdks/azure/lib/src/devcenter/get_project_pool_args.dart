// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_project_pool_get_project_pool_args_doc}
/// Arguments for getProjectPool.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_project_pool_get_project_pool_args_doc}
class const GetProjectPoolArgs({
  /// The ID of the associated Dev Center Project.
  required final pulumi.Input<String> devCenterProjectId,

  /// The name of this Dev Center Project Pool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterProjectId': devCenterProjectId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterProjectId: pulumi.decodeInput(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
