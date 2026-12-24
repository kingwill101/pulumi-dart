// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chaos_capability_args_doc}
/// The set of arguments for Capability.
/// {@endtemplate}
/// {@macro pulumi_chaos_capability_args_doc}
class const CapabilityArgs({
  /// String that represents a Capability resource name.
  final pulumi.Input<String?>? capabilityName,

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
      'capabilityName': ?capabilityName,
      'parentProviderNamespace': parentProviderNamespace,
      'parentResourceName': parentResourceName,
      'parentResourceType': parentResourceType,
      'resourceGroupName': resourceGroupName,
      'targetName': targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilityName: pulumi.decodeOptionalInput(
        map['capabilityName'],
        pulumi.decodeString,
      ),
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
