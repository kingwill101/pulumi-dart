import 'package:pulumi/pulumi.dart' as pulumi;

import 'hana_backup_data.dart';
import 'sql_backup_data.dart';
import 'vmbackup_data.dart';

/// {@template pulumi_workloads_acssbackup_connection_args_doc}
/// The set of arguments for ACSSBackupConnection.
/// {@endtemplate}
/// {@macro pulumi_workloads_acssbackup_connection_args_doc}
class const ACSSBackupConnectionArgs({
  /// Information about the recovery services vault and backup policy used for backup.
  final pulumi.Input<dynamic>? backupData,

  /// The name of the backup connection resource of virtual instance for SAP.
  final pulumi.Input<String?>? backupName,

  /// The name of the connector resource
  required final pulumi.Input<String> connectorName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [backupData].
  pulumi.Output<ACSSBackupConnectionArgsBackupDataUnion?>?
  get backupDataValue => switch (backupData) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ACSSBackupConnectionArgsBackupDataUnion?>(
        input,
        (value) => value == null
            ? null
            : ACSSBackupConnectionArgsBackupDataUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupData': ?backupData,
      'backupName': ?backupName,
      'connectorName': connectorName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupData: pulumi.decodeOptionalInput(
        map['backupData'],
        (value) => value,
      ),
      backupName: pulumi.decodeOptionalInput(
        map['backupName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'backupType' wire property.
sealed class ACSSBackupConnectionArgsBackupDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ACSSBackupConnectionArgsBackupDataUnion item => item,
    HanaBackupData item =>
      ACSSBackupConnectionArgsBackupDataUnionAsHanaBackupData(item),
    SqlBackupData item =>
      ACSSBackupConnectionArgsBackupDataUnionAsSqlBackupData(item),
    VMBackupData item => ACSSBackupConnectionArgsBackupDataUnionAsVMBackupData(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ACSSBackupConnectionArgsBackupDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ACSSBackupConnectionArgsBackupDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['backupType']) {
    'HANA' => ACSSBackupConnectionArgsBackupDataUnionAsHanaBackupData(
      HanaBackupData.fromMap(map),
    ),
    'SQL' => ACSSBackupConnectionArgsBackupDataUnionAsSqlBackupData(
      SqlBackupData.fromMap(map),
    ),
    'VM' => ACSSBackupConnectionArgsBackupDataUnionAsVMBackupData(
      VMBackupData.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ACSSBackupConnectionArgsBackupDataUnion discriminator',
    ),
  };
}

final class const ACSSBackupConnectionArgsBackupDataUnionAsHanaBackupData(
  final HanaBackupData value,
) extends ACSSBackupConnectionArgsBackupDataUnion {
  @override
  Map<String, dynamic> toMap() => {'backupType': 'HANA', ...value.toMap()};
}

final class const ACSSBackupConnectionArgsBackupDataUnionAsSqlBackupData(
  final SqlBackupData value,
) extends ACSSBackupConnectionArgsBackupDataUnion {
  @override
  Map<String, dynamic> toMap() => {'backupType': 'SQL', ...value.toMap()};
}

final class const ACSSBackupConnectionArgsBackupDataUnionAsVMBackupData(
  final VMBackupData value,
) extends ACSSBackupConnectionArgsBackupDataUnion {
  @override
  Map<String, dynamic> toMap() => {'backupType': 'VM', ...value.toMap()};
}
