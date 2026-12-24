import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_first_party_managed_certificate_parameters_response.dart';
import 'customer_certificate_parameters_response.dart';
import 'managed_certificate_parameters_response.dart';
import 'system_data_response.dart';
import 'url_signing_key_parameters_response.dart';

/// Result data returned by getSecret.
class const GetSecretResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? deploymentStatus,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// object which contains secret parameters
  final dynamic parameters,

  /// The name of the profile which holds the secret.
  final String? profileName,

  /// Provisioning status
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [parameters].
  GetSecretResultParametersUnion? get parametersValue => pulumi.decodeOptional(
    parameters,
    GetSecretResultParametersUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deploymentStatus': ?deploymentStatus,
      'id': ?id,
      'name': ?name,
      'parameters': ?parameters,
      'profileName': ?profileName,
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
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(map['parameters'], (value) => value),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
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

/// Typed variants selected by the 'type' wire property.
sealed class GetSecretResultParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSecretResultParametersUnion item => item,
    AzureFirstPartyManagedCertificateParametersResponse item =>
      GetSecretResultParametersUnionAsAzureFirstPartyManagedCertificateParametersResponse(
        item,
      ),
    CustomerCertificateParametersResponse item =>
      GetSecretResultParametersUnionAsCustomerCertificateParametersResponse(
        item,
      ),
    ManagedCertificateParametersResponse item =>
      GetSecretResultParametersUnionAsManagedCertificateParametersResponse(
        item,
      ),
    UrlSigningKeyParametersResponse item =>
      GetSecretResultParametersUnionAsUrlSigningKeyParametersResponse(item),
    Map map => pulumi.decodeObject(map, GetSecretResultParametersUnion.fromMap),
    _ => throw FormatException('Invalid GetSecretResultParametersUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureFirstPartyManagedCertificate' =>
      GetSecretResultParametersUnionAsAzureFirstPartyManagedCertificateParametersResponse(
        AzureFirstPartyManagedCertificateParametersResponse.fromMap(map),
      ),
    'CustomerCertificate' =>
      GetSecretResultParametersUnionAsCustomerCertificateParametersResponse(
        CustomerCertificateParametersResponse.fromMap(map),
      ),
    'ManagedCertificate' =>
      GetSecretResultParametersUnionAsManagedCertificateParametersResponse(
        ManagedCertificateParametersResponse.fromMap(map),
      ),
    'UrlSigningKey' =>
      GetSecretResultParametersUnionAsUrlSigningKeyParametersResponse(
        UrlSigningKeyParametersResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSecretResultParametersUnion discriminator',
    ),
  };
}

final class const GetSecretResultParametersUnionAsAzureFirstPartyManagedCertificateParametersResponse(
  final AzureFirstPartyManagedCertificateParametersResponse value,
) extends GetSecretResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFirstPartyManagedCertificate',
    ...value.toMap(),
  };
}

final class const GetSecretResultParametersUnionAsCustomerCertificateParametersResponse(
  final CustomerCertificateParametersResponse value,
) extends GetSecretResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CustomerCertificate',
    ...value.toMap(),
  };
}

final class const GetSecretResultParametersUnionAsManagedCertificateParametersResponse(
  final ManagedCertificateParametersResponse value,
) extends GetSecretResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ManagedCertificate',
    ...value.toMap(),
  };
}

final class const GetSecretResultParametersUnionAsUrlSigningKeyParametersResponse(
  final UrlSigningKeyParametersResponse value,
) extends GetSecretResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'UrlSigningKey', ...value.toMap()};
}
