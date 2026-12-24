// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chaos_target_args_doc}
/// The set of arguments for Target.
/// {@endtemplate}
/// {@macro pulumi_chaos_target_args_doc}
class const TargetArgs({
  /// Location of the target resource.
  final pulumi.Input<String?>? location,

  /// String that represents a resource provider namespace.
  required final pulumi.Input<String> parentProviderNamespace,

  /// String that represents a resource name.
  required final pulumi.Input<String> parentResourceName,

  /// String that represents a resource type.
  required final pulumi.Input<String> parentResourceType,

  /// The properties of the target resource.
  required final pulumi.Input<dynamic> properties,

  /// String that represents an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// String that represents a Target resource name.
  final pulumi.Input<String?>? targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'parentProviderNamespace': parentProviderNamespace,
      'parentResourceName': parentResourceName,
      'parentResourceType': parentResourceType,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'targetName': ?targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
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
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeOptionalInput(
        map['targetName'],
        pulumi.decodeString,
      ),
    );
  }
}
