// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_tenant_access_secrets_args_doc}
/// Arguments for listTenantAccessSecrets.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_tenant_access_secrets_args_doc}
class const ListTenantAccessSecretsArgs({
  /// The identifier of the Access configuration.
  required final pulumi.Input<String> accessName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessName': accessName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessName: pulumi.decodeInput(map['accessName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
