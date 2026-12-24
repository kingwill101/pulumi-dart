// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedredis_get_get_args_doc}
/// Arguments for get.
/// {@endtemplate}
/// {@macro pulumi_managedredis_get_get_args_doc}
class const GetArgs({
  /// The name of the Managed Redis instance.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Managed Redis instance exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
