// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_settings_create_database_default_permission.dart';
import 'data_lake_settings_create_table_default_permission.dart';

/// {@template pulumi_lakeformation_data_lake_settings_data_lake_settings_args_doc}
/// The set of arguments for DataLakeSettings.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_data_lake_settings_data_lake_settings_args_doc}
class const DataLakeSettingsArgs({
  /// Set of ARNs of AWS Lake Formation principals (IAM users or roles).
  final pulumi.Input<List<String>?>? admins,

  /// Whether to allow Amazon EMR clusters to access data managed by Lake Formation.
  final pulumi.Input<bool?>? allowExternalDataFiltering,

  /// Whether to allow a third-party query engine to get data access credentials without session tags when a caller has full data access permissions.
  final pulumi.Input<bool?>? allowFullTableExternalDataAccess,

  /// Lake Formation relies on a privileged process secured by Amazon EMR or the third party integrator to tag the user's role while assuming it.
  final pulumi.Input<List<String>?>? authorizedSessionTagValueLists,

  /// Identifier for the Data Catalog. By default, the account ID.
  final pulumi.Input<String?>? catalogId,

  /// Up to three configuration blocks of principal permissions for default create database permissions. Detailed below.
  final pulumi.Input<List<DataLakeSettingsCreateDatabaseDefaultPermission>?>?
  createDatabaseDefaultPermissions,

  /// Up to three configuration blocks of principal permissions for default create table permissions. Detailed below.
  final pulumi.Input<List<DataLakeSettingsCreateTableDefaultPermission>?>?
  createTableDefaultPermissions,

  /// A list of the account IDs of Amazon Web Services accounts with Amazon EMR clusters that are to perform data filtering.
  final pulumi.Input<List<String>?>? externalDataFilteringAllowLists,

  /// Key-value map of additional configuration. Valid values for the `CROSS_ACCOUNT_VERSION` key are `"1"`, `"2"`, `"3"`, or `"4"`. `SET_CONTEXT` is also returned with a value of `TRUE`. In a fresh account, prior to configuring, `CROSS_ACCOUNT_VERSION` is `"1"`. Destroying this resource sets the `CROSS_ACCOUNT_VERSION` to `"1"`.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Set of ARNs of AWS Lake Formation principals (IAM users or roles) with only view access to the resources.
  final pulumi.Input<List<String>?>? readOnlyAdmins,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of the resource-owning account IDs that the caller's account can use to share their user access details (user ARNs).
  ///
  /// &gt; **NOTE:** Although optional, not including `admins`, `createDatabaseDefaultPermissions`, `createTableDefaultPermissions`, `parameters`, and/or `trustedResourceOwners` results in the setting being cleared.
  final pulumi.Input<List<String>?>? trustedResourceOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admins': ?admins,
      'allowExternalDataFiltering': ?allowExternalDataFiltering,
      'allowFullTableExternalDataAccess': ?allowFullTableExternalDataAccess,
      'authorizedSessionTagValueLists': ?authorizedSessionTagValueLists,
      'catalogId': ?catalogId,
      'createDatabaseDefaultPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataLakeSettingsCreateDatabaseDefaultPermission>,
            List<Map<String, dynamic>>
          >(
            createDatabaseDefaultPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  DataLakeSettingsCreateDatabaseDefaultPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTableDefaultPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataLakeSettingsCreateTableDefaultPermission>,
            List<Map<String, dynamic>>
          >(
            createTableDefaultPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  DataLakeSettingsCreateTableDefaultPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalDataFilteringAllowLists': ?externalDataFilteringAllowLists,
      'parameters': ?parameters,
      'readOnlyAdmins': ?readOnlyAdmins,
      'region': ?region,
      'trustedResourceOwners': ?trustedResourceOwners,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admins: pulumi.decodeOptionalInput(
        map['admins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowExternalDataFiltering: pulumi.decodeOptionalInput(
        map['allowExternalDataFiltering'],
        pulumi.decodeBool,
      ),
      allowFullTableExternalDataAccess: pulumi.decodeOptionalInput(
        map['allowFullTableExternalDataAccess'],
        pulumi.decodeBool,
      ),
      authorizedSessionTagValueLists: pulumi.decodeOptionalInput(
        map['authorizedSessionTagValueLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      createDatabaseDefaultPermissions: pulumi.decodeOptionalInput(
        map['createDatabaseDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          DataLakeSettingsCreateDatabaseDefaultPermission.fromMap,
        ),
      ),
      createTableDefaultPermissions: pulumi.decodeOptionalInput(
        map['createTableDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          DataLakeSettingsCreateTableDefaultPermission.fromMap,
        ),
      ),
      externalDataFilteringAllowLists: pulumi.decodeOptionalInput(
        map['externalDataFilteringAllowLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      readOnlyAdmins: pulumi.decodeOptionalInput(
        map['readOnlyAdmins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trustedResourceOwners: pulumi.decodeOptionalInput(
        map['trustedResourceOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
