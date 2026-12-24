// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_database_create_table_default_permission.dart';
import 'catalog_database_federated_database.dart';
import 'catalog_database_target_database.dart';

/// {@template pulumi_glue_catalog_database_catalog_database_args_doc}
/// The set of arguments for CatalogDatabase.
/// {@endtemplate}
/// {@macro pulumi_glue_catalog_database_catalog_database_args_doc}
class const CatalogDatabaseArgs({
  /// ID of the Glue Catalog to create the database in. If omitted, this defaults to the AWS Account ID.
  final pulumi.Input<String?>? catalogId,

  /// Creates a set of default permissions on the table for principals. See `createTableDefaultPermission` Block below.
  final pulumi.Input<List<CatalogDatabaseCreateTableDefaultPermission>?>?
  createTableDefaultPermissions,

  /// Description of the database.
  final pulumi.Input<String?>? description,

  /// Configuration block that references an entity outside the AWS Glue Data Catalog. See `federatedDatabase` Block below.
  final pulumi.Input<CatalogDatabaseFederatedDatabase?>? federatedDatabase,

  /// Location of the database (for example, an HDFS path).
  final pulumi.Input<String?>? locationUri,

  /// Name of the database. The acceptable characters are lowercase letters, numbers, and the underscore character.
  final pulumi.Input<String?>? name,

  /// List of key-value pairs that define parameters and properties of the database.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block for a target database for resource linking. See `targetDatabase` Block below.
  final pulumi.Input<CatalogDatabaseTargetDatabase?>? targetDatabase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'createTableDefaultPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CatalogDatabaseCreateTableDefaultPermission>,
            List<Map<String, dynamic>>
          >(
            createTableDefaultPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogDatabaseCreateTableDefaultPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'federatedDatabase':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogDatabaseFederatedDatabase,
            Map<String, dynamic>
          >(federatedDatabase, (value) => value.toMap()),
      'locationUri': ?locationUri,
      'name': ?name,
      'parameters': ?parameters,
      'region': ?region,
      'tags': ?tags,
      'targetDatabase':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogDatabaseTargetDatabase,
            Map<String, dynamic>
          >(targetDatabase, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      createTableDefaultPermissions: pulumi.decodeOptionalInput(
        map['createTableDefaultPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogDatabaseCreateTableDefaultPermission.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      federatedDatabase: pulumi.decodeOptionalObjectInput(
        map['federatedDatabase'],
        CatalogDatabaseFederatedDatabase.fromMap,
      ),
      locationUri: pulumi.decodeOptionalInput(
        map['locationUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDatabase: pulumi.decodeOptionalObjectInput(
        map['targetDatabase'],
        CatalogDatabaseTargetDatabase.fromMap,
      ),
    );
  }
}
