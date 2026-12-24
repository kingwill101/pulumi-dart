// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_catalog_property.dart';
import 'get_catalog_create_database_default_permission.dart';
import 'get_catalog_create_table_default_permission.dart';
import 'get_catalog_federated_catalog.dart';
import 'get_catalog_target_redshift_catalog.dart';

/// Result data returned by getCatalog.
class const GetCatalogResult({
  /// Whether third-party engines can access data in Amazon S3 locations that are registered with Lake Formation.
  final String? allowFullTableExternalDataAccess,

  /// ARN of the Glue Catalog.
  final String? arn,

  /// ID of the parent catalog.
  final String? catalogId,

  /// Catalog properties. See `catalogProperties` Block below.
  final List<GetCatalogCatalogProperty>? catalogProperties,

  /// Default permissions on databases for principals. See `createDatabaseDefaultPermissions` Block below.
  final List<GetCatalogCreateDatabaseDefaultPermission>?
  createDatabaseDefaultPermissions,

  /// Default permissions on tables for principals. See `createTableDefaultPermissions` Block below.
  final List<GetCatalogCreateTableDefaultPermission>?
  createTableDefaultPermissions,

  /// Time at which the catalog was created.
  final String? createTime,

  /// Description of the catalog.
  final String? description,

  /// Federated catalog configuration. See `federatedCatalog` Block below.
  final List<GetCatalogFederatedCatalog>? federatedCatalogs,
  final String? name,

  /// Map of key-value pairs that define parameters and properties of the catalog.
  final Map<String, String>? parameters,
  final String? region,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,

  /// Target Redshift catalog configuration. See `targetRedshiftCatalog` Block below.
  final List<GetCatalogTargetRedshiftCatalog>? targetRedshiftCatalogs,

  /// Time at which the catalog was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowFullTableExternalDataAccess': ?allowFullTableExternalDataAccess,
      'arn': ?arn,
      'catalogId': ?catalogId,
      'catalogProperties': ?switch (catalogProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogCatalogProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createDatabaseDefaultPermissions':
          ?switch (createDatabaseDefaultPermissions) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetCatalogCreateDatabaseDefaultPermission,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'createTableDefaultPermissions': ?switch (createTableDefaultPermissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogCreateTableDefaultPermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'description': ?description,
      'federatedCatalogs': ?switch (federatedCatalogs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogFederatedCatalog,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'parameters': ?parameters,
      'region': ?region,
      'tags': ?tags,
      'targetRedshiftCatalogs': ?switch (targetRedshiftCatalogs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogTargetRedshiftCatalog,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowFullTableExternalDataAccess: pulumi.decodeOptional(
        map['allowFullTableExternalDataAccess'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      catalogId: pulumi.decodeOptional(map['catalogId'], pulumi.decodeString),
      catalogProperties: pulumi.decodeOptional(
        map['catalogProperties'],
        (value) =>
            pulumi.decodeObjectList(value, GetCatalogCatalogProperty.fromMap),
      ),
      createDatabaseDefaultPermissions: pulumi.decodeOptional(
        map['createDatabaseDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogCreateDatabaseDefaultPermission.fromMap,
        ),
      ),
      createTableDefaultPermissions: pulumi.decodeOptional(
        map['createTableDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogCreateTableDefaultPermission.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      federatedCatalogs: pulumi.decodeOptional(
        map['federatedCatalogs'],
        (value) =>
            pulumi.decodeObjectList(value, GetCatalogFederatedCatalog.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRedshiftCatalogs: pulumi.decodeOptional(
        map['targetRedshiftCatalogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogTargetRedshiftCatalog.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
