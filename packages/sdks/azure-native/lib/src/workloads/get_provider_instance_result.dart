import 'package:pulumi/pulumi.dart' as pulumi;

import 'db2_provider_instance_properties_response.dart';
import 'error_detail_response.dart';
import 'hana_db_provider_instance_properties_response.dart';
import 'health_response.dart';
import 'ms_sql_server_provider_instance_properties_response.dart';
import 'oracle_provider_instance_properties_response.dart';
import 'prometheus_ha_cluster_provider_instance_properties_response.dart';
import 'prometheus_os_provider_instance_properties_response.dart';
import 'sap_net_weaver_provider_instance_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getProviderInstance.
class const GetProviderInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Defines the provider instance errors.
  final ErrorDetailResponse? errors,

  /// Resource health details
  final HealthResponse? health,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Defines the provider specific properties.
  final dynamic providerSettings,

  /// State of provisioning of the provider instance
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [providerSettings].
  GetProviderInstanceResultProviderSettingsUnion? get providerSettingsValue =>
      pulumi.decodeOptional(
        providerSettings,
        GetProviderInstanceResultProviderSettingsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'errors': ?errors?.toMap(),
      'health': ?health?.toMap(),
      'id': ?id,
      'name': ?name,
      'providerSettings': ?providerSettings,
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
      errors: pulumi.decodeNullableObject(
        map['errors'],
        ErrorDetailResponse.fromMap,
      ),
      health: pulumi.decodeNullableObject(
        map['health'],
        HealthResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerSettings: pulumi.decodeOptional(
        map['providerSettings'],
        (value) => value,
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

/// Typed variants selected by the 'providerType' wire property.
sealed class GetProviderInstanceResultProviderSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProviderInstanceResultProviderSettingsUnion item => item,
    Db2ProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsDb2ProviderInstancePropertiesResponse(
        item,
      ),
    MsSqlServerProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsMsSqlServerProviderInstancePropertiesResponse(
        item,
      ),
    OracleProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsOracleProviderInstancePropertiesResponse(
        item,
      ),
    PrometheusHaClusterProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsPrometheusHaClusterProviderInstancePropertiesResponse(
        item,
      ),
    PrometheusOsProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsPrometheusOsProviderInstancePropertiesResponse(
        item,
      ),
    HanaDbProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsHanaDbProviderInstancePropertiesResponse(
        item,
      ),
    SapNetWeaverProviderInstancePropertiesResponse item =>
      GetProviderInstanceResultProviderSettingsUnionAsSapNetWeaverProviderInstancePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProviderInstanceResultProviderSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProviderInstanceResultProviderSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['providerType']) {
    'Db2' =>
      GetProviderInstanceResultProviderSettingsUnionAsDb2ProviderInstancePropertiesResponse(
        Db2ProviderInstancePropertiesResponse.fromMap(map),
      ),
    'MsSqlServer' =>
      GetProviderInstanceResultProviderSettingsUnionAsMsSqlServerProviderInstancePropertiesResponse(
        MsSqlServerProviderInstancePropertiesResponse.fromMap(map),
      ),
    'Oracle' =>
      GetProviderInstanceResultProviderSettingsUnionAsOracleProviderInstancePropertiesResponse(
        OracleProviderInstancePropertiesResponse.fromMap(map),
      ),
    'PrometheusHaCluster' =>
      GetProviderInstanceResultProviderSettingsUnionAsPrometheusHaClusterProviderInstancePropertiesResponse(
        PrometheusHaClusterProviderInstancePropertiesResponse.fromMap(map),
      ),
    'PrometheusOS' =>
      GetProviderInstanceResultProviderSettingsUnionAsPrometheusOsProviderInstancePropertiesResponse(
        PrometheusOsProviderInstancePropertiesResponse.fromMap(map),
      ),
    'SapHana' =>
      GetProviderInstanceResultProviderSettingsUnionAsHanaDbProviderInstancePropertiesResponse(
        HanaDbProviderInstancePropertiesResponse.fromMap(map),
      ),
    'SapNetWeaver' =>
      GetProviderInstanceResultProviderSettingsUnionAsSapNetWeaverProviderInstancePropertiesResponse(
        SapNetWeaverProviderInstancePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProviderInstanceResultProviderSettingsUnion discriminator',
    ),
  };
}

final class const GetProviderInstanceResultProviderSettingsUnionAsDb2ProviderInstancePropertiesResponse(
  final Db2ProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'providerType': 'Db2', ...value.toMap()};
}

final class const GetProviderInstanceResultProviderSettingsUnionAsMsSqlServerProviderInstancePropertiesResponse(
  final MsSqlServerProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'MsSqlServer',
    ...value.toMap(),
  };
}

final class const GetProviderInstanceResultProviderSettingsUnionAsOracleProviderInstancePropertiesResponse(
  final OracleProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'providerType': 'Oracle', ...value.toMap()};
}

final class const GetProviderInstanceResultProviderSettingsUnionAsPrometheusHaClusterProviderInstancePropertiesResponse(
  final PrometheusHaClusterProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'PrometheusHaCluster',
    ...value.toMap(),
  };
}

final class const GetProviderInstanceResultProviderSettingsUnionAsPrometheusOsProviderInstancePropertiesResponse(
  final PrometheusOsProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'PrometheusOS',
    ...value.toMap(),
  };
}

final class const GetProviderInstanceResultProviderSettingsUnionAsHanaDbProviderInstancePropertiesResponse(
  final HanaDbProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'providerType': 'SapHana', ...value.toMap()};
}

final class const GetProviderInstanceResultProviderSettingsUnionAsSapNetWeaverProviderInstancePropertiesResponse(
  final SapNetWeaverProviderInstancePropertiesResponse value,
) extends GetProviderInstanceResultProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'SapNetWeaver',
    ...value.toMap(),
  };
}
