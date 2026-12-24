import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_recovery_service_vault_protection_intent_response.dart';
import 'azure_resource_protection_intent_response.dart';
import 'azure_workload_auto_protection_intent_response.dart';
import 'azure_workload_container_auto_protection_intent_response.dart';
import 'azure_workload_sqlauto_protection_intent_response.dart';

/// Result data returned by getProtectionIntent.
class const GetProtectionIntentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Optional ETag.
  final String? eTag,

  /// Resource Id represents the complete path to the resource.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name associated with the resource.
  final String? name,

  /// ProtectionIntentResource properties
  final dynamic properties,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type represents the complete path of the form Namespace/ResourceType/ResourceType/...
  final String? type,
}) {
  /// Typed view of [properties].
  GetProtectionIntentResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetProtectionIntentResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'protectionIntentItemType' wire property.
sealed class GetProtectionIntentResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProtectionIntentResultPropertiesUnion item => item,
    AzureResourceProtectionIntentResponse item =>
      GetProtectionIntentResultPropertiesUnionAsAzureResourceProtectionIntentResponse(
        item,
      ),
    AzureWorkloadAutoProtectionIntentResponse item =>
      GetProtectionIntentResultPropertiesUnionAsAzureWorkloadAutoProtectionIntentResponse(
        item,
      ),
    AzureWorkloadContainerAutoProtectionIntentResponse item =>
      GetProtectionIntentResultPropertiesUnionAsAzureWorkloadContainerAutoProtectionIntentResponse(
        item,
      ),
    AzureWorkloadSQLAutoProtectionIntentResponse item =>
      GetProtectionIntentResultPropertiesUnionAsAzureWorkloadSQLAutoProtectionIntentResponse(
        item,
      ),
    AzureRecoveryServiceVaultProtectionIntentResponse item =>
      GetProtectionIntentResultPropertiesUnionAsAzureRecoveryServiceVaultProtectionIntentResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProtectionIntentResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProtectionIntentResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['protectionIntentItemType']) {
    'AzureResourceItem' =>
      GetProtectionIntentResultPropertiesUnionAsAzureResourceProtectionIntentResponse(
        AzureResourceProtectionIntentResponse.fromMap(map),
      ),
    'AzureWorkloadAutoProtectionIntent' =>
      GetProtectionIntentResultPropertiesUnionAsAzureWorkloadAutoProtectionIntentResponse(
        AzureWorkloadAutoProtectionIntentResponse.fromMap(map),
      ),
    'AzureWorkloadContainerAutoProtectionIntent' =>
      GetProtectionIntentResultPropertiesUnionAsAzureWorkloadContainerAutoProtectionIntentResponse(
        AzureWorkloadContainerAutoProtectionIntentResponse.fromMap(map),
      ),
    'AzureWorkloadSQLAutoProtectionIntent' =>
      GetProtectionIntentResultPropertiesUnionAsAzureWorkloadSQLAutoProtectionIntentResponse(
        AzureWorkloadSQLAutoProtectionIntentResponse.fromMap(map),
      ),
    'RecoveryServiceVaultItem' =>
      GetProtectionIntentResultPropertiesUnionAsAzureRecoveryServiceVaultProtectionIntentResponse(
        AzureRecoveryServiceVaultProtectionIntentResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProtectionIntentResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetProtectionIntentResultPropertiesUnionAsAzureResourceProtectionIntentResponse(
  final AzureResourceProtectionIntentResponse value,
) extends GetProtectionIntentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureResourceItem',
    ...value.toMap(),
  };
}

final class const GetProtectionIntentResultPropertiesUnionAsAzureWorkloadAutoProtectionIntentResponse(
  final AzureWorkloadAutoProtectionIntentResponse value,
) extends GetProtectionIntentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureWorkloadAutoProtectionIntent',
    ...value.toMap(),
  };
}

final class const GetProtectionIntentResultPropertiesUnionAsAzureWorkloadContainerAutoProtectionIntentResponse(
  final AzureWorkloadContainerAutoProtectionIntentResponse value,
) extends GetProtectionIntentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureWorkloadContainerAutoProtectionIntent',
    ...value.toMap(),
  };
}

final class const GetProtectionIntentResultPropertiesUnionAsAzureWorkloadSQLAutoProtectionIntentResponse(
  final AzureWorkloadSQLAutoProtectionIntentResponse value,
) extends GetProtectionIntentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureWorkloadSQLAutoProtectionIntent',
    ...value.toMap(),
  };
}

final class const GetProtectionIntentResultPropertiesUnionAsAzureRecoveryServiceVaultProtectionIntentResponse(
  final AzureRecoveryServiceVaultProtectionIntentResponse value,
) extends GetProtectionIntentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'RecoveryServiceVaultItem',
    ...value.toMap(),
  };
}
