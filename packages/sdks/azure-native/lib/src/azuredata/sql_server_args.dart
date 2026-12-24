// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredata_sql_server_args_doc}
/// The set of arguments for SqlServer.
/// {@endtemplate}
/// {@macro pulumi_azuredata_sql_server_args_doc}
class const SqlServerArgs({
  /// Cores of the Sql Server.
  final pulumi.Input<int?>? cores,

  /// Sql Server Edition.
  final pulumi.Input<String?>? edition,

  /// Sql Server Json Property Bag.
  final pulumi.Input<String?>? propertyBag,

  /// ID for Parent Sql Server Registration.
  final pulumi.Input<String?>? registrationID,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL Server.
  final pulumi.Input<String?>? sqlServerName,

  /// Name of the SQL Server registration.
  required final pulumi.Input<String> sqlServerRegistrationName,

  /// Version of the Sql Server.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cores': ?cores,
      'edition': ?edition,
      'propertyBag': ?propertyBag,
      'registrationID': ?registrationID,
      'resourceGroupName': resourceGroupName,
      'sqlServerName': ?sqlServerName,
      'sqlServerRegistrationName': sqlServerRegistrationName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cores: pulumi.decodeOptionalInput(map['cores'], pulumi.decodeInt),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      propertyBag: pulumi.decodeOptionalInput(
        map['propertyBag'],
        pulumi.decodeString,
      ),
      registrationID: pulumi.decodeOptionalInput(
        map['registrationID'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerName: pulumi.decodeOptionalInput(
        map['sqlServerName'],
        pulumi.decodeString,
      ),
      sqlServerRegistrationName: pulumi.decodeInput(
        map['sqlServerRegistrationName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
