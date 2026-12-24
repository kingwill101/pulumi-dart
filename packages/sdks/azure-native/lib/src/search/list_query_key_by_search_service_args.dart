// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_search_list_query_key_by_search_service_args_doc}
/// Arguments for listQueryKeyBySearchService.
/// {@endtemplate}
/// {@macro pulumi_search_list_query_key_by_search_service_args_doc}
class const ListQueryKeyBySearchServiceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure AI Search service associated with the specified resource group.
  required final pulumi.Input<String> searchServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'searchServiceName': searchServiceName,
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
    );
  }
}
