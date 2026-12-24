import 'package:pulumi/pulumi.dart' as pulumi;

import 'db2_provider_instance_properties.dart';
import 'hana_db_provider_instance_properties.dart';
import 'ms_sql_server_provider_instance_properties.dart';
import 'oracle_provider_instance_properties.dart';
import 'prometheus_ha_cluster_provider_instance_properties.dart';
import 'prometheus_os_provider_instance_properties.dart';
import 'sap_net_weaver_provider_instance_properties.dart';

/// {@template pulumi_workloads_provider_instance_args_doc}
/// The set of arguments for ProviderInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_provider_instance_args_doc}
class const ProviderInstanceArgs({
  /// Name of the SAP monitor resource.
  required final pulumi.Input<String> monitorName,

  /// Name of the provider instance.
  final pulumi.Input<String?>? providerInstanceName,

  /// Defines the provider specific properties.
  final pulumi.Input<dynamic>? providerSettings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [providerSettings].
  pulumi.Output<ProviderInstanceArgsProviderSettingsUnion?>?
  get providerSettingsValue => switch (providerSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ProviderInstanceArgsProviderSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : ProviderInstanceArgsProviderSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorName': monitorName,
      'providerInstanceName': ?providerInstanceName,
      'providerSettings': ?providerSettings,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      providerInstanceName: pulumi.decodeOptionalInput(
        map['providerInstanceName'],
        pulumi.decodeString,
      ),
      providerSettings: pulumi.decodeOptionalInput(
        map['providerSettings'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'providerType' wire property.
sealed class ProviderInstanceArgsProviderSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProviderInstanceArgsProviderSettingsUnion item => item,
    Db2ProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsDb2ProviderInstanceProperties(
        item,
      ),
    MsSqlServerProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsMsSqlServerProviderInstanceProperties(
        item,
      ),
    OracleProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsOracleProviderInstanceProperties(
        item,
      ),
    PrometheusHaClusterProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsPrometheusHaClusterProviderInstanceProperties(
        item,
      ),
    PrometheusOsProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsPrometheusOsProviderInstanceProperties(
        item,
      ),
    HanaDbProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsHanaDbProviderInstanceProperties(
        item,
      ),
    SapNetWeaverProviderInstanceProperties item =>
      ProviderInstanceArgsProviderSettingsUnionAsSapNetWeaverProviderInstanceProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ProviderInstanceArgsProviderSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProviderInstanceArgsProviderSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['providerType']) {
    'Db2' =>
      ProviderInstanceArgsProviderSettingsUnionAsDb2ProviderInstanceProperties(
        Db2ProviderInstanceProperties.fromMap(map),
      ),
    'MsSqlServer' =>
      ProviderInstanceArgsProviderSettingsUnionAsMsSqlServerProviderInstanceProperties(
        MsSqlServerProviderInstanceProperties.fromMap(map),
      ),
    'Oracle' =>
      ProviderInstanceArgsProviderSettingsUnionAsOracleProviderInstanceProperties(
        OracleProviderInstanceProperties.fromMap(map),
      ),
    'PrometheusHaCluster' =>
      ProviderInstanceArgsProviderSettingsUnionAsPrometheusHaClusterProviderInstanceProperties(
        PrometheusHaClusterProviderInstanceProperties.fromMap(map),
      ),
    'PrometheusOS' =>
      ProviderInstanceArgsProviderSettingsUnionAsPrometheusOsProviderInstanceProperties(
        PrometheusOsProviderInstanceProperties.fromMap(map),
      ),
    'SapHana' =>
      ProviderInstanceArgsProviderSettingsUnionAsHanaDbProviderInstanceProperties(
        HanaDbProviderInstanceProperties.fromMap(map),
      ),
    'SapNetWeaver' =>
      ProviderInstanceArgsProviderSettingsUnionAsSapNetWeaverProviderInstanceProperties(
        SapNetWeaverProviderInstanceProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProviderInstanceArgsProviderSettingsUnion discriminator',
    ),
  };
}

final class const ProviderInstanceArgsProviderSettingsUnionAsDb2ProviderInstanceProperties(
  final Db2ProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'providerType': 'Db2', ...value.toMap()};
}

final class const ProviderInstanceArgsProviderSettingsUnionAsMsSqlServerProviderInstanceProperties(
  final MsSqlServerProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'MsSqlServer',
    ...value.toMap(),
  };
}

final class const ProviderInstanceArgsProviderSettingsUnionAsOracleProviderInstanceProperties(
  final OracleProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'providerType': 'Oracle', ...value.toMap()};
}

final class const ProviderInstanceArgsProviderSettingsUnionAsPrometheusHaClusterProviderInstanceProperties(
  final PrometheusHaClusterProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'PrometheusHaCluster',
    ...value.toMap(),
  };
}

final class const ProviderInstanceArgsProviderSettingsUnionAsPrometheusOsProviderInstanceProperties(
  final PrometheusOsProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'PrometheusOS',
    ...value.toMap(),
  };
}

final class const ProviderInstanceArgsProviderSettingsUnionAsHanaDbProviderInstanceProperties(
  final HanaDbProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'providerType': 'SapHana', ...value.toMap()};
}

final class const ProviderInstanceArgsProviderSettingsUnionAsSapNetWeaverProviderInstanceProperties(
  final SapNetWeaverProviderInstanceProperties value,
) extends ProviderInstanceArgsProviderSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'providerType': 'SapNetWeaver',
    ...value.toMap(),
  };
}
