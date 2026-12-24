// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chaos_get_target_args_doc}
/// Arguments for getTarget.
/// {@endtemplate}
/// {@macro pulumi_chaos_get_target_args_doc}
class const GetTargetArgs({
  /// String that represents a resource provider namespace.
  required final pulumi.Input<String> parentProviderNamespace,

  /// String that represents a resource name.
  required final pulumi.Input<String> parentResourceName,

  /// String that represents a resource type.
  required final pulumi.Input<String> parentResourceType,

  /// String that represents an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// String that represents a Target resource name.
  required final pulumi.Input<String> targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentProviderNamespace': parentProviderNamespace,
      'parentResourceName': parentResourceName,
      'parentResourceType': parentResourceType,
      'resourceGroupName': resourceGroupName,
      'targetName': targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentProviderNamespace: pulumi.decodeInput(
        map['parentProviderNamespace'],
        pulumi.decodeString,
      ),
      parentResourceName: pulumi.decodeInput(
        map['parentResourceName'],
        pulumi.decodeString,
      ),
      parentResourceType: pulumi.decodeInput(
        map['parentResourceType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
    );
  }
}
