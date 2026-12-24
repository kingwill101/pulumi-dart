// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error.dart';

/// {@template pulumi_mysqldiscovery_my_sqlserver_args_doc}
/// The set of arguments for MySQLServer.
/// {@endtemplate}
/// {@macro pulumi_mysqldiscovery_my_sqlserver_args_doc}
class const MySQLServerArgs({
  /// mysql server edition.
  final pulumi.Input<dynamic>? edition,

  /// The list of errors.
  final pulumi.Input<List<Error>?>? errors,

  /// The Server IP/host name.
  final pulumi.Input<List<String>?>? hostIp,

  /// The Server IP/host name.
  required final pulumi.Input<String> hostName,

  /// Resource labels.
  final pulumi.Input<Map<String, String>?>? labels,

  /// discovery Machine Id
  final pulumi.Input<String?>? machineId,

  /// The mysql server version.
  final pulumi.Input<String?>? mysqlVersion,

  /// The number of database.
  final pulumi.Input<double?>? numberOfDatabase,

  /// MySQL Server port number
  required final pulumi.Input<String> portNumber,

  /// Gets or sets the provisioning state.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Server
  final pulumi.Input<String?>? serverName,

  /// The name of Site
  required final pulumi.Input<String> siteName,

  /// Time when mysql version support end.
  final pulumi.Input<String?>? supportEndIn,

  /// mysql version support status.
  final pulumi.Input<dynamic>? supportStatus,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edition': ?edition,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<Error>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) => pulumi.Input.encodeList<Error, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'hostIp': ?hostIp,
      'hostName': hostName,
      'labels': ?labels,
      'machineId': ?machineId,
      'mysqlVersion': ?mysqlVersion,
      'numberOfDatabase': ?numberOfDatabase,
      'portNumber': portNumber,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'serverName': ?serverName,
      'siteName': siteName,
      'supportEndIn': ?supportEndIn,
      'supportStatus': ?supportStatus,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edition: pulumi.decodeOptionalInput(map['edition'], (value) => value),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, Error.fromMap),
      ),
      hostIp: pulumi.decodeOptionalInput(
        map['hostIp'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
      mysqlVersion: pulumi.decodeOptionalInput(
        map['mysqlVersion'],
        pulumi.decodeString,
      ),
      numberOfDatabase: pulumi.decodeOptionalInput(
        map['numberOfDatabase'],
        pulumi.decodeNumber,
      ),
      portNumber: pulumi.decodeInput(map['portNumber'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      supportEndIn: pulumi.decodeOptionalInput(
        map['supportEndIn'],
        pulumi.decodeString,
      ),
      supportStatus: pulumi.decodeOptionalInput(
        map['supportStatus'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
