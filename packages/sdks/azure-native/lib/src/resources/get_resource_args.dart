// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_resource_args_doc}
/// Arguments for getResource.
/// {@endtemplate}
/// {@macro pulumi_resources_get_resource_args_doc}
class const GetResourceArgs({
  /// The API version to use for the operation.
  required final pulumi.Input<String> apiVersion,

  /// The parent resource identity.
  required final pulumi.Input<String> parentResourcePath,

  /// The name of the resource group containing the resource to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource to get.
  required final pulumi.Input<String> resourceName,

  /// The namespace of the resource provider.
  required final pulumi.Input<String> resourceProviderNamespace,

  /// The resource type of the resource.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'parentResourcePath': parentResourcePath,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resourceProviderNamespace': resourceProviderNamespace,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      parentResourcePath: pulumi.decodeInput(
        map['parentResourcePath'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceProviderNamespace: pulumi.decodeInput(
        map['resourceProviderNamespace'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
