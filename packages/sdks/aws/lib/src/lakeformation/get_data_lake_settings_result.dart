// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_lake_settings_create_database_default_permission.dart';
import 'get_data_lake_settings_create_table_default_permission.dart';

/// Result data returned by getDataLakeSettings.
class const GetDataLakeSettingsResult({
  /// List of ARNs of AWS Lake Formation principals (IAM users or roles).
  final List<String>? admins,

  /// Whether to allow Amazon EMR clusters to access data managed by Lake Formation.
  final bool? allowExternalDataFiltering,

  /// Whether to allow a third-party query engine to get data access credentials without session tags when a caller has full data access permissions.
  final bool? allowFullTableExternalDataAccess,

  /// Lake Formation relies on a privileged process secured by Amazon EMR or the third party integrator to tag the user's role while assuming it.
  final List<String>? authorizedSessionTagValueLists,
  final String? catalogId,

  /// Up to three configuration blocks of principal permissions for default create database permissions. Detailed below.
  final List<GetDataLakeSettingsCreateDatabaseDefaultPermission>?
  createDatabaseDefaultPermissions,

  /// Up to three configuration blocks of principal permissions for default create table permissions. Detailed below.
  final List<GetDataLakeSettingsCreateTableDefaultPermission>?
  createTableDefaultPermissions,

  /// A list of the account IDs of Amazon Web Services accounts with Amazon EMR clusters that are to perform data filtering.
  final List<String>? externalDataFilteringAllowLists,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Key-value map of additional configuration. `CROSS_ACCOUNT_VERSION` will be set to values `"1"`, `"2"`, `"3"`, or `"4"`. `SET_CONTEXT` will also be returned with a value of `TRUE`. In a fresh account, prior to configuring, `CROSS_ACCOUNT_VERSION` is `"1"`.
  final Map<String, String>? parameters,

  /// List of ARNs of AWS Lake Formation principals (IAM users or roles) with only view access to the resources.
  final List<String>? readOnlyAdmins,
  final String? region,

  /// List of the resource-owning account IDs that the caller's account can use to share their user access details (user ARNs).
  final List<String>? trustedResourceOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admins': ?admins,
      'allowExternalDataFiltering': ?allowExternalDataFiltering,
      'allowFullTableExternalDataAccess': ?allowFullTableExternalDataAccess,
      'authorizedSessionTagValueLists': ?authorizedSessionTagValueLists,
      'catalogId': ?catalogId,
      'createDatabaseDefaultPermissions':
          ?switch (createDatabaseDefaultPermissions) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetDataLakeSettingsCreateDatabaseDefaultPermission,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'createTableDefaultPermissions': ?switch (createTableDefaultPermissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataLakeSettingsCreateTableDefaultPermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'externalDataFilteringAllowLists': ?externalDataFilteringAllowLists,
      'id': ?id,
      'parameters': ?parameters,
      'readOnlyAdmins': ?readOnlyAdmins,
      'region': ?region,
      'trustedResourceOwners': ?trustedResourceOwners,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admins: pulumi.decodeOptional(
        map['admins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowExternalDataFiltering: pulumi.decodeOptional(
        map['allowExternalDataFiltering'],
        pulumi.decodeBool,
      ),
      allowFullTableExternalDataAccess: pulumi.decodeOptional(
        map['allowFullTableExternalDataAccess'],
        pulumi.decodeBool,
      ),
      authorizedSessionTagValueLists: pulumi.decodeOptional(
        map['authorizedSessionTagValueLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      catalogId: pulumi.decodeOptional(map['catalogId'], pulumi.decodeString),
      createDatabaseDefaultPermissions: pulumi.decodeOptional(
        map['createDatabaseDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataLakeSettingsCreateDatabaseDefaultPermission.fromMap,
        ),
      ),
      createTableDefaultPermissions: pulumi.decodeOptional(
        map['createTableDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataLakeSettingsCreateTableDefaultPermission.fromMap,
        ),
      ),
      externalDataFilteringAllowLists: pulumi.decodeOptional(
        map['externalDataFilteringAllowLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      readOnlyAdmins: pulumi.decodeOptional(
        map['readOnlyAdmins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      trustedResourceOwners: pulumi.decodeOptional(
        map['trustedResourceOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
