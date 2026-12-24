// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_search_get_shared_private_link_resource_args_doc}
/// Arguments for getSharedPrivateLinkResource.
/// {@endtemplate}
/// {@macro pulumi_search_get_shared_private_link_resource_args_doc}
class const GetSharedPrivateLinkResourceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure AI Search service associated with the specified resource group.
  required final pulumi.Input<String> searchServiceName,

  /// The name of the shared private link resource managed by the Azure AI Search service within the specified resource group.
  required final pulumi.Input<String> sharedPrivateLinkResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'searchServiceName': searchServiceName,
      'sharedPrivateLinkResourceName': sharedPrivateLinkResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      searchServiceName: pulumi.decodeInput(
        map['searchServiceName'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResourceName: pulumi.decodeInput(
        map['sharedPrivateLinkResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
