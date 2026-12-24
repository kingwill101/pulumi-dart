import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_share_protection_policy_response.dart';
import 'azure_iaa_svmprotection_policy_response.dart';
import 'azure_sql_protection_policy_response.dart';
import 'azure_vm_workload_protection_policy_response.dart';
import 'generic_protection_policy_response.dart';
import 'mab_protection_policy_response.dart';

/// Result data returned by getProtectionPolicy.
class const GetProtectionPolicyResult({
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

  /// ProtectionPolicyResource properties
  final dynamic properties,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type represents the complete path of the form Namespace/ResourceType/ResourceType/...
  final String? type,
}) {
  /// Typed view of [properties].
  GetProtectionPolicyResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetProtectionPolicyResultPropertiesUnion.fromValue,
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

/// Typed variants selected by the 'backupManagementType' wire property.
sealed class GetProtectionPolicyResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProtectionPolicyResultPropertiesUnion item => item,
    AzureIaaSVMProtectionPolicyResponse item =>
      GetProtectionPolicyResultPropertiesUnionAsAzureIaaSVMProtectionPolicyResponse(
        item,
      ),
    AzureSqlProtectionPolicyResponse item =>
      GetProtectionPolicyResultPropertiesUnionAsAzureSqlProtectionPolicyResponse(
        item,
      ),
    AzureFileShareProtectionPolicyResponse item =>
      GetProtectionPolicyResultPropertiesUnionAsAzureFileShareProtectionPolicyResponse(
        item,
      ),
    AzureVmWorkloadProtectionPolicyResponse item =>
      GetProtectionPolicyResultPropertiesUnionAsAzureVmWorkloadProtectionPolicyResponse(
        item,
      ),
    GenericProtectionPolicyResponse item =>
      GetProtectionPolicyResultPropertiesUnionAsGenericProtectionPolicyResponse(
        item,
      ),
    MabProtectionPolicyResponse item =>
      GetProtectionPolicyResultPropertiesUnionAsMabProtectionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProtectionPolicyResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProtectionPolicyResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['backupManagementType']) {
    'AzureIaasVM' =>
      GetProtectionPolicyResultPropertiesUnionAsAzureIaaSVMProtectionPolicyResponse(
        AzureIaaSVMProtectionPolicyResponse.fromMap(map),
      ),
    'AzureSql' =>
      GetProtectionPolicyResultPropertiesUnionAsAzureSqlProtectionPolicyResponse(
        AzureSqlProtectionPolicyResponse.fromMap(map),
      ),
    'AzureStorage' =>
      GetProtectionPolicyResultPropertiesUnionAsAzureFileShareProtectionPolicyResponse(
        AzureFileShareProtectionPolicyResponse.fromMap(map),
      ),
    'AzureWorkload' =>
      GetProtectionPolicyResultPropertiesUnionAsAzureVmWorkloadProtectionPolicyResponse(
        AzureVmWorkloadProtectionPolicyResponse.fromMap(map),
      ),
    'GenericProtectionPolicy' =>
      GetProtectionPolicyResultPropertiesUnionAsGenericProtectionPolicyResponse(
        GenericProtectionPolicyResponse.fromMap(map),
      ),
    'MAB' =>
      GetProtectionPolicyResultPropertiesUnionAsMabProtectionPolicyResponse(
        MabProtectionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProtectionPolicyResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetProtectionPolicyResultPropertiesUnionAsAzureIaaSVMProtectionPolicyResponse(
  final AzureIaaSVMProtectionPolicyResponse value,
) extends GetProtectionPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureIaasVM',
    ...value.toMap(),
  };
}

final class const GetProtectionPolicyResultPropertiesUnionAsAzureSqlProtectionPolicyResponse(
  final AzureSqlProtectionPolicyResponse value,
) extends GetProtectionPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureSql',
    ...value.toMap(),
  };
}

final class const GetProtectionPolicyResultPropertiesUnionAsAzureFileShareProtectionPolicyResponse(
  final AzureFileShareProtectionPolicyResponse value,
) extends GetProtectionPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureStorage',
    ...value.toMap(),
  };
}

final class const GetProtectionPolicyResultPropertiesUnionAsAzureVmWorkloadProtectionPolicyResponse(
  final AzureVmWorkloadProtectionPolicyResponse value,
) extends GetProtectionPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureWorkload',
    ...value.toMap(),
  };
}

final class const GetProtectionPolicyResultPropertiesUnionAsGenericProtectionPolicyResponse(
  final GenericProtectionPolicyResponse value,
) extends GetProtectionPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'GenericProtectionPolicy',
    ...value.toMap(),
  };
}

final class const GetProtectionPolicyResultPropertiesUnionAsMabProtectionPolicyResponse(
  final MabProtectionPolicyResponse value,
) extends GetProtectionPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'MAB',
    ...value.toMap(),
  };
}
