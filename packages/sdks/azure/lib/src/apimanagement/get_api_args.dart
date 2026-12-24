// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_api_get_api_args_doc}
/// Arguments for getApi.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_api_get_api_args_doc}
class const GetApiArgs({
  /// The name of the API Management Service in which the API Management API exists.
  required final pulumi.Input<String> apiManagementName,

  /// The name of the API Management API.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group in which the API Management Service exists.
  required final pulumi.Input<String> resourceGroupName,

  /// The Revision of the API Management API.
  required final pulumi.Input<String> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'revision': revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
    );
  }
}
