// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_hostname_binding_certificate_response.dart';
import 'gateway_hostname_binding_key_vault_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApiGatewayHostnameBinding.
class const GetApiGatewayHostnameBindingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The hostnames of the data-plane gateway to which requests can be sent.
  final GatewayHostnameBindingCertificateResponse? certificate,

  /// If eTag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? eTag,

  /// The default hostname of the data-plane gateway.
  final String? hostname,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The link to the API Management service workspace.
  final GatewayHostnameBindingKeyVaultResponse? keyVault,

  /// The name of the resource
  final String? name,

  /// The current provisioning state of the API Management gateway hostname binding.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'certificate': ?certificate?.toMap(),
      'eTag': ?eTag,
      'hostname': ?hostname,
      'id': ?id,
      'keyVault': ?keyVault?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeNullableObject(
        map['certificate'],
        GatewayHostnameBindingCertificateResponse.fromMap,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVault: pulumi.decodeNullableObject(
        map['keyVault'],
        GatewayHostnameBindingKeyVaultResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
