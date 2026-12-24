import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_db_elastic_pool_target_properties.dart';
import 'sql_db_single_database_target_properties.dart';
import 'sql_mi_target_properties.dart';
import 'sql_vm_target_properties.dart';

/// {@template pulumi_databasewatcher_target_args_doc}
/// The set of arguments for Target.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_target_args_doc}
class const TargetArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The target resource name.
  final pulumi.Input<String?>? targetName,

  /// The database watcher name.
  required final pulumi.Input<String> watcherName,
}) {
  /// Typed view of [properties].
  pulumi.Output<TargetArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<TargetArgsPropertiesUnion?>(
          input,
          (value) =>
              value == null ? null : TargetArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'targetName': ?targetName,
      'watcherName': watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeOptionalInput(
        map['targetName'],
        pulumi.decodeString,
      ),
      watcherName: pulumi.decodeInput(map['watcherName'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'targetType' wire property.
sealed class TargetArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TargetArgsPropertiesUnion item => item,
    SqlDbSingleDatabaseTargetProperties item =>
      TargetArgsPropertiesUnionAsSqlDbSingleDatabaseTargetProperties(item),
    SqlDbElasticPoolTargetProperties item =>
      TargetArgsPropertiesUnionAsSqlDbElasticPoolTargetProperties(item),
    SqlMiTargetProperties item =>
      TargetArgsPropertiesUnionAsSqlMiTargetProperties(item),
    SqlVmTargetProperties item =>
      TargetArgsPropertiesUnionAsSqlVmTargetProperties(item),
    Map map => pulumi.decodeObject(map, TargetArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid TargetArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['targetType']) {
    'SqlDb' => TargetArgsPropertiesUnionAsSqlDbSingleDatabaseTargetProperties(
      SqlDbSingleDatabaseTargetProperties.fromMap(map),
    ),
    'SqlEp' => TargetArgsPropertiesUnionAsSqlDbElasticPoolTargetProperties(
      SqlDbElasticPoolTargetProperties.fromMap(map),
    ),
    'SqlMi' => TargetArgsPropertiesUnionAsSqlMiTargetProperties(
      SqlMiTargetProperties.fromMap(map),
    ),
    'SqlVm' => TargetArgsPropertiesUnionAsSqlVmTargetProperties(
      SqlVmTargetProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown TargetArgsPropertiesUnion discriminator',
    ),
  };
}

final class const TargetArgsPropertiesUnionAsSqlDbSingleDatabaseTargetProperties(
  final SqlDbSingleDatabaseTargetProperties value,
) extends TargetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlDb', ...value.toMap()};
}

final class const TargetArgsPropertiesUnionAsSqlDbElasticPoolTargetProperties(
  final SqlDbElasticPoolTargetProperties value,
) extends TargetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlEp', ...value.toMap()};
}

final class const TargetArgsPropertiesUnionAsSqlMiTargetProperties(
  final SqlMiTargetProperties value,
) extends TargetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlMi', ...value.toMap()};
}

final class const TargetArgsPropertiesUnionAsSqlVmTargetProperties(
  final SqlVmTargetProperties value,
) extends TargetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'targetType': 'SqlVm', ...value.toMap()};
}
