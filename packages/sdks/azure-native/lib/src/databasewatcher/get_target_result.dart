import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_db_elastic_pool_target_properties_response.dart';
import 'sql_db_single_database_target_properties_response.dart';
import 'sql_mi_target_properties_response.dart';
import 'sql_vm_target_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTarget.
class const GetTargetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetTargetResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetTargetResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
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

/// Typed variants selected by the 'targetType' wire property.
sealed class GetTargetResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetTargetResultPropertiesUnion item => item,
    SqlDbSingleDatabaseTargetPropertiesResponse item =>
      GetTargetResultPropertiesUnionAsSqlDbSingleDatabaseTargetPropertiesResponse(
        item,
      ),
    SqlDbElasticPoolTargetPropertiesResponse item =>
      GetTargetResultPropertiesUnionAsSqlDbElasticPoolTargetPropertiesResponse(
        item,
      ),
    SqlMiTargetPropertiesResponse item =>
      GetTargetResultPropertiesUnionAsSqlMiTargetPropertiesResponse(item),
    SqlVmTargetPropertiesResponse item =>
      GetTargetResultPropertiesUnionAsSqlVmTargetPropertiesResponse(item),
    Map map => pulumi.decodeObject(map, GetTargetResultPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid GetTargetResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['targetType']) {
    'SqlDb' =>
      GetTargetResultPropertiesUnionAsSqlDbSingleDatabaseTargetPropertiesResponse(
        SqlDbSingleDatabaseTargetPropertiesResponse.fromMap(map),
      ),
    'SqlEp' =>
      GetTargetResultPropertiesUnionAsSqlDbElasticPoolTargetPropertiesResponse(
        SqlDbElasticPoolTargetPropertiesResponse.fromMap(map),
      ),
    'SqlMi' => GetTargetResultPropertiesUnionAsSqlMiTargetPropertiesResponse(
      SqlMiTargetPropertiesResponse.fromMap(map),
    ),
    'SqlVm' => GetTargetResultPropertiesUnionAsSqlVmTargetPropertiesResponse(
      SqlVmTargetPropertiesResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetTargetResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetTargetResultPropertiesUnionAsSqlDbSingleDatabaseTargetPropertiesResponse(
  final SqlDbSingleDatabaseTargetPropertiesResponse value,
) extends GetTargetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlDb', ...value.toMap()};
}

final class const GetTargetResultPropertiesUnionAsSqlDbElasticPoolTargetPropertiesResponse(
  final SqlDbElasticPoolTargetPropertiesResponse value,
) extends GetTargetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlEp', ...value.toMap()};
}

final class const GetTargetResultPropertiesUnionAsSqlMiTargetPropertiesResponse(
  final SqlMiTargetPropertiesResponse value,
) extends GetTargetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlMi', ...value.toMap()};
}

final class const GetTargetResultPropertiesUnionAsSqlVmTargetPropertiesResponse(
  final SqlVmTargetPropertiesResponse value,
) extends GetTargetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlVm', ...value.toMap()};
}
