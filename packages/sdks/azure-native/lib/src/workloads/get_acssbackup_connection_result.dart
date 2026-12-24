import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_error_definition_response.dart';
import 'hana_backup_data_response.dart';
import 'sql_backup_data_response.dart';
import 'system_data_response.dart';
import 'vmbackup_data_response.dart';

/// Result data returned by getACSSBackupConnection.
class const GetACSSBackupConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Information about the recovery services vault and backup policy used for backup.
  final dynamic backupData,

  /// Defines the errors related to backup connection resource of virtual instance for SAP.
  final ConnectorErrorDefinitionResponse? errors,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [backupData].
  GetACSSBackupConnectionResultBackupDataUnion? get backupDataValue =>
      pulumi.decodeOptional(
        backupData,
        GetACSSBackupConnectionResultBackupDataUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backupData': ?backupData,
      'errors': ?errors?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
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
      backupData: pulumi.decodeOptional(map['backupData'], (value) => value),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        ConnectorErrorDefinitionResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'backupType' wire property.
sealed class GetACSSBackupConnectionResultBackupDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetACSSBackupConnectionResultBackupDataUnion item => item,
    HanaBackupDataResponse item =>
      GetACSSBackupConnectionResultBackupDataUnionAsHanaBackupDataResponse(
        item,
      ),
    SqlBackupDataResponse item =>
      GetACSSBackupConnectionResultBackupDataUnionAsSqlBackupDataResponse(item),
    VMBackupDataResponse item =>
      GetACSSBackupConnectionResultBackupDataUnionAsVMBackupDataResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetACSSBackupConnectionResultBackupDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetACSSBackupConnectionResultBackupDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['backupType']) {
    'HANA' =>
      GetACSSBackupConnectionResultBackupDataUnionAsHanaBackupDataResponse(
        HanaBackupDataResponse.fromMap(map),
      ),
    'SQL' =>
      GetACSSBackupConnectionResultBackupDataUnionAsSqlBackupDataResponse(
        SqlBackupDataResponse.fromMap(map),
      ),
    'VM' => GetACSSBackupConnectionResultBackupDataUnionAsVMBackupDataResponse(
      VMBackupDataResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetACSSBackupConnectionResultBackupDataUnion discriminator',
    ),
  };
}

final class const GetACSSBackupConnectionResultBackupDataUnionAsHanaBackupDataResponse(
  final HanaBackupDataResponse value,
) extends GetACSSBackupConnectionResultBackupDataUnion {
  @override
  Map<String, dynamic> toMap() => {'backupType': 'HANA', ...value.toMap()};
}

final class const GetACSSBackupConnectionResultBackupDataUnionAsSqlBackupDataResponse(
  final SqlBackupDataResponse value,
) extends GetACSSBackupConnectionResultBackupDataUnion {
  @override
  Map<String, dynamic> toMap() => {'backupType': 'SQL', ...value.toMap()};
}

final class const GetACSSBackupConnectionResultBackupDataUnionAsVMBackupDataResponse(
  final VMBackupDataResponse value,
) extends GetACSSBackupConnectionResultBackupDataUnion {
  @override
  Map<String, dynamic> toMap() => {'backupType': 'VM', ...value.toMap()};
}
