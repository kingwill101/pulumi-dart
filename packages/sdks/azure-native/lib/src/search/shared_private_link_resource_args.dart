// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_private_link_resource_properties.dart';

/// {@template pulumi_search_shared_private_link_resource_args_doc}
/// The set of arguments for SharedPrivateLinkResource.
/// {@endtemplate}
/// {@macro pulumi_search_shared_private_link_resource_args_doc}
class const SharedPrivateLinkResourceArgs({
  /// Describes the properties of a shared private link resource managed by the Azure AI Search service.
  final pulumi.Input<SharedPrivateLinkResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure AI Search service associated with the specified resource group.
  required final pulumi.Input<String> searchServiceName,

  /// The name of the shared private link resource managed by the Azure AI Search service within the specified resource group.
  final pulumi.Input<String?>? sharedPrivateLinkResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SharedPrivateLinkResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'searchServiceName': searchServiceName,
      'sharedPrivateLinkResourceName': ?sharedPrivateLinkResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SharedPrivateLinkResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      searchServiceName: pulumi.decodeInput(
        map['searchServiceName'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResourceName: pulumi.decodeOptionalInput(
        map['sharedPrivateLinkResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
