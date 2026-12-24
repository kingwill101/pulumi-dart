import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_credential_response.dart';
import 'service_principal_credential_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCredentialOperation.
class const GetCredentialOperationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Properties of credentials.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetCredentialOperationResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetCredentialOperationResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetCredentialOperationResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetCredentialOperationResultPropertiesUnion item => item,
    ManagedIdentityCredentialResponse item =>
      GetCredentialOperationResultPropertiesUnionAsManagedIdentityCredentialResponse(
        item,
      ),
    ServicePrincipalCredentialResponse item =>
      GetCredentialOperationResultPropertiesUnionAsServicePrincipalCredentialResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetCredentialOperationResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetCredentialOperationResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ManagedIdentity' =>
      GetCredentialOperationResultPropertiesUnionAsManagedIdentityCredentialResponse(
        ManagedIdentityCredentialResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      GetCredentialOperationResultPropertiesUnionAsServicePrincipalCredentialResponse(
        ServicePrincipalCredentialResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetCredentialOperationResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetCredentialOperationResultPropertiesUnionAsManagedIdentityCredentialResponse(
  final ManagedIdentityCredentialResponse value,
) extends GetCredentialOperationResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManagedIdentity', ...value.toMap()};
}

final class const GetCredentialOperationResultPropertiesUnionAsServicePrincipalCredentialResponse(
  final ServicePrincipalCredentialResponse value,
) extends GetCredentialOperationResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServicePrincipal',
    ...value.toMap(),
  };
}
