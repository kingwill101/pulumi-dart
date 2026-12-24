// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication.dart';
import 'backup_policy.dart';
import 'client_connection.dart';
import 'migration.dart';
import 'monitoring.dart';

/// Properties of SqlServerInstance.
class const SqlServerInstanceProperties({
  /// Authentication related configuration for the SQL Server Instance.
  final pulumi.Input<Authentication?>? authentication,

  /// The backup profile for the SQL server.
  final pulumi.Input<BackupPolicy?>? backupPolicy,

  /// Client connection related configuration.
  final pulumi.Input<ClientConnection?>? clientConnection,

  /// The number of total cores of the Operating System Environment (OSE) hosting the SQL Server instance.
  final pulumi.Input<String?>? cores,

  /// SQL Server edition.
  final pulumi.Input<dynamic>? edition,

  /// Type of host for Azure Arc SQL Server
  final pulumi.Input<dynamic>? hostType,

  /// SQL Server instance name.
  final pulumi.Input<String?>? instanceName,

  /// Migration related configuration.
  final pulumi.Input<Migration?>? migration,

  /// The monitoring configuration.
  final pulumi.Input<Monitoring?>? monitoring,

  /// Indicates if the resource represents a SQL Server engine or a SQL Server component service installed on the host.
  final pulumi.Input<dynamic>? serviceType,

  /// Upgrade Action for this resource is locked until it expires. The Expiration time indicated by this value. It is not locked when it is empty.
  final pulumi.Input<String?>? upgradeLockedUntil,

  /// SQL Server version.
  final pulumi.Input<dynamic>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            Authentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'backupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicy,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'clientConnection':
          ?pulumi.Input.mapOptionalInputValue<
            ClientConnection,
            Map<String, dynamic>
          >(clientConnection, (value) => value.toMap()),
      'cores': ?cores,
      'edition': ?edition,
      'hostType': ?hostType,
      'instanceName': ?instanceName,
      'migration':
          ?pulumi.Input.mapOptionalInputValue<Migration, Map<String, dynamic>>(
            migration,
            (value) => value.toMap(),
          ),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<Monitoring, Map<String, dynamic>>(
            monitoring,
            (value) => value.toMap(),
          ),
      'serviceType': ?serviceType,
      'upgradeLockedUntil': ?upgradeLockedUntil,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        Authentication.fromMap,
      ),
      backupPolicy: pulumi.decodeOptionalObjectInput(
        map['backupPolicy'],
        BackupPolicy.fromMap,
      ),
      clientConnection: pulumi.decodeOptionalObjectInput(
        map['clientConnection'],
        ClientConnection.fromMap,
      ),
      cores: pulumi.decodeOptionalInput(map['cores'], pulumi.decodeString),
      edition: pulumi.decodeOptionalInput(map['edition'], (value) => value),
      hostType: pulumi.decodeOptionalInput(map['hostType'], (value) => value),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      migration: pulumi.decodeOptionalObjectInput(
        map['migration'],
        Migration.fromMap,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        Monitoring.fromMap,
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        (value) => value,
      ),
      upgradeLockedUntil: pulumi.decodeOptionalInput(
        map['upgradeLockedUntil'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
    );
  }
}
