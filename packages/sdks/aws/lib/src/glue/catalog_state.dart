// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_catalog_properties.dart';
import 'catalog_create_database_default_permission.dart';
import 'catalog_create_table_default_permission.dart';
import 'catalog_federated_catalog.dart';
import 'catalog_target_redshift_catalog.dart';
import 'catalog_timeouts.dart';

/// Input properties used for looking up and filtering Catalog resources.
class const CatalogState({
  /// Whether third-party engines can access data in Amazon S3 locations that are registered with Lake Formation. Valid values are `True` and `False`.
  final pulumi.Input<String?>? allowFullTableExternalDataAccess,

  /// ARN of the Glue Catalog.
  final pulumi.Input<String?>? arn,

  /// ID of the parent catalog.
  final pulumi.Input<String?>? catalogId,

  /// Configuration block of properties for the catalog. See `catalogProperties` Block below.
  final pulumi.Input<CatalogCatalogProperties?>? catalogProperties,

  /// List of default permissions on databases for principals. See `createDatabaseDefaultPermissions` Block below.
  final pulumi.Input<List<CatalogCreateDatabaseDefaultPermission>?>?
  createDatabaseDefaultPermissions,

  /// List of default permissions on tables for principals. See `createTableDefaultPermissions` Block below.
  final pulumi.Input<List<CatalogCreateTableDefaultPermission>?>?
  createTableDefaultPermissions,

  /// Time at which the catalog was created.
  final pulumi.Input<String?>? createTime,

  /// Description of the catalog.
  final pulumi.Input<String?>? description,

  /// Configuration block for a federated catalog. See `federatedCatalog` Block below.
  final pulumi.Input<CatalogFederatedCatalog?>? federatedCatalog,

  /// Name of the catalog.
  final pulumi.Input<String?>? name,

  /// Whether to overwrite existing Lake Formation permissions on child resources with the default permissions. Valid values are `Accept` and `Deny`.
  final pulumi.Input<String?>? overwriteChildResourcePermissionsWithDefault,

  /// Map of key-value pairs that define parameters and properties of the catalog.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for a target Redshift catalog. See `targetRedshiftCatalog` Block below.
  final pulumi.Input<CatalogTargetRedshiftCatalog?>? targetRedshiftCatalog,
  final pulumi.Input<CatalogTimeouts?>? timeouts,

  /// Time at which the catalog was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowFullTableExternalDataAccess': ?allowFullTableExternalDataAccess,
      'arn': ?arn,
      'catalogId': ?catalogId,
      'catalogProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogCatalogProperties,
            Map<String, dynamic>
          >(catalogProperties, (value) => value.toMap()),
      'createDatabaseDefaultPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CatalogCreateDatabaseDefaultPermission>,
            List<Map<String, dynamic>>
          >(
            createDatabaseDefaultPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogCreateDatabaseDefaultPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTableDefaultPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CatalogCreateTableDefaultPermission>,
            List<Map<String, dynamic>>
          >(
            createTableDefaultPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogCreateTableDefaultPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'description': ?description,
      'federatedCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogFederatedCatalog,
            Map<String, dynamic>
          >(federatedCatalog, (value) => value.toMap()),
      'name': ?name,
      'overwriteChildResourcePermissionsWithDefault':
          ?overwriteChildResourcePermissionsWithDefault,
      'parameters': ?parameters,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetRedshiftCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTargetRedshiftCatalog,
            Map<String, dynamic>
          >(targetRedshiftCatalog, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowFullTableExternalDataAccess: pulumi.decodeOptionalInput(
        map['allowFullTableExternalDataAccess'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      catalogProperties: pulumi.decodeOptionalObjectInput(
        map['catalogProperties'],
        CatalogCatalogProperties.fromMap,
      ),
      createDatabaseDefaultPermissions: pulumi.decodeOptionalInput(
        map['createDatabaseDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogCreateDatabaseDefaultPermission.fromMap,
        ),
      ),
      createTableDefaultPermissions: pulumi.decodeOptionalInput(
        map['createTableDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogCreateTableDefaultPermission.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      federatedCatalog: pulumi.decodeOptionalObjectInput(
        map['federatedCatalog'],
        CatalogFederatedCatalog.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overwriteChildResourcePermissionsWithDefault: pulumi.decodeOptionalInput(
        map['overwriteChildResourcePermissionsWithDefault'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRedshiftCatalog: pulumi.decodeOptionalObjectInput(
        map['targetRedshiftCatalog'],
        CatalogTargetRedshiftCatalog.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CatalogTimeouts.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
