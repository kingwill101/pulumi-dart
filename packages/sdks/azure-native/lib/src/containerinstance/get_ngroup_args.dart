// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerinstance_get_ngroup_args_doc}
/// Arguments for getNGroup.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_get_ngroup_args_doc}
class const GetNGroupArgs({
  /// The NGroups name.
  required final pulumi.Input<String> ngroupsName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ngroupsName': ngroupsName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ngroupsName: pulumi.decodeInput(map['ngroupsName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
