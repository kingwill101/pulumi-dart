// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_type.dart';
import 'google_cloud_datacatalog_v1_business_context.dart';
import 'google_cloud_datacatalog_v1_cloud_bigtable_system_spec.dart';
import 'google_cloud_datacatalog_v1_database_table_spec.dart';
import 'google_cloud_datacatalog_v1_dataset_spec.dart';
import 'google_cloud_datacatalog_v1_fileset_spec.dart';
import 'google_cloud_datacatalog_v1_gcs_fileset_spec.dart';
import 'google_cloud_datacatalog_v1_looker_system_spec.dart';
import 'google_cloud_datacatalog_v1_model_spec.dart';
import 'google_cloud_datacatalog_v1_routine_spec.dart';
import 'google_cloud_datacatalog_v1_schema.dart';
import 'google_cloud_datacatalog_v1_service_spec.dart';
import 'google_cloud_datacatalog_v1_sql_database_system_spec.dart';
import 'google_cloud_datacatalog_v1_system_timestamps.dart';
import 'google_cloud_datacatalog_v1_usage_signal.dart';

/// {@template pulumi_datacatalog_v1_entry_args_doc}
/// The set of arguments for Entry.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_v1_entry_args_doc}
class const EntryArgs({
  /// Business Context of the entry. Not supported for BigQuery datasets
  final pulumi.Input<GoogleCloudDatacatalogV1BusinessContext?>? businessContext,

  /// Specification that applies to Cloud Bigtable system. Only settable when `integrated_system` is equal to `CLOUD_BIGTABLE`
  final pulumi.Input<GoogleCloudDatacatalogV1CloudBigtableSystemSpec?>?
  cloudBigtableSystemSpec,

  /// Specification that applies to a data source connection. Valid only for entries with the `DATA_SOURCE_CONNECTION` type.
  final pulumi.Input<Map<String, dynamic>?>? dataSourceConnectionSpec,

  /// Specification that applies to a table resource. Valid only for entries with the `TABLE` or `EXPLORE` type.
  final pulumi.Input<GoogleCloudDatacatalogV1DatabaseTableSpec?>?
  databaseTableSpec,

  /// Specification that applies to a dataset.
  final pulumi.Input<GoogleCloudDatacatalogV1DatasetSpec?>? datasetSpec,

  /// Entry description that can consist of several sentences or paragraphs that describe entry contents. The description must not contain Unicode non-characters as well as C0 and C1 control codes except tabs (HT), new lines (LF), carriage returns (CR), and page breaks (FF). The maximum size is 2000 bytes when encoded in UTF-8. Default value is an empty string.
  final pulumi.Input<String?>? description,

  /// Display name of an entry. The maximum size is 500 bytes when encoded in UTF-8. Default value is an empty string.
  final pulumi.Input<String?>? displayName,
  required final pulumi.Input<String> entryGroupId,

  /// Required. The ID of the entry to create. The ID must contain only letters (a-z, A-Z), numbers (0-9), and underscores (_). The maximum size is 64 bytes when encoded in UTF-8.
  required final pulumi.Input<String> entryId,

  /// Specification that applies to a fileset resource. Valid only for entries with the `FILESET` type.
  final pulumi.Input<GoogleCloudDatacatalogV1FilesetSpec?>? filesetSpec,

  /// [Fully Qualified Name (FQN)](https://cloud.google.com//data-catalog/docs/fully-qualified-names) of the resource. Set automatically for entries representing resources from synced systems. Settable only during creation, and read-only later. Can be used for search and lookup of the entries.
  final pulumi.Input<String?>? fullyQualifiedName,

  /// Specification that applies to a Cloud Storage fileset. Valid only for entries with the `FILESET` type.
  final pulumi.Input<GoogleCloudDatacatalogV1GcsFilesetSpec?>? gcsFilesetSpec,

  /// Cloud labels attached to the entry. In Data Catalog, you can create and modify labels attached only to custom entries. Synced entries have unmodifiable labels that come from the source system.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The resource this metadata entry refers to. For Google Cloud Platform resources, `linked_resource` is the [Full Resource Name] (https://cloud.google.com/apis/design/resource_names#full_resource_name). For example, the `linked_resource` for a table resource from BigQuery is: `//bigquery.googleapis.com/projects/{PROJECT_ID}/datasets/{DATASET_ID}/tables/{TABLE_ID}` Output only when the entry is one of the types in the `EntryType` enum. For entries with a `user_specified_type`, this field is optional and defaults to an empty string. The resource string must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), periods (.), colons (:), slashes (/), dashes (-), and hashes (#). The maximum size is 200 bytes when encoded in UTF-8.
  final pulumi.Input<String?>? linkedResource,
  final pulumi.Input<String?>? location,

  /// Specification that applies to Looker sysstem. Only settable when `user_specified_system` is equal to `LOOKER`
  final pulumi.Input<GoogleCloudDatacatalogV1LookerSystemSpec?>?
  lookerSystemSpec,

  /// Model specification.
  final pulumi.Input<GoogleCloudDatacatalogV1ModelSpec?>? modelSpec,
  final pulumi.Input<String?>? project,

  /// Specification that applies to a user-defined function or procedure. Valid only for entries with the `ROUTINE` type.
  final pulumi.Input<GoogleCloudDatacatalogV1RoutineSpec?>? routineSpec,

  /// Schema of the entry. An entry might not have any schema attached to it.
  final pulumi.Input<GoogleCloudDatacatalogV1Schema?>? schema,

  /// Specification that applies to a Service resource.
  final pulumi.Input<GoogleCloudDatacatalogV1ServiceSpec?>? serviceSpec,

  /// Timestamps from the underlying resource, not from the Data Catalog entry. Output only when the entry has a system listed in the `IntegratedSystem` enum. For entries with `user_specified_system`, this field is optional and defaults to an empty timestamp.
  final pulumi.Input<GoogleCloudDatacatalogV1SystemTimestamps?>?
  sourceSystemTimestamps,

  /// Specification that applies to a relational database system. Only settable when `user_specified_system` is equal to `SQL_DATABASE`
  final pulumi.Input<GoogleCloudDatacatalogV1SqlDatabaseSystemSpec?>?
  sqlDatabaseSystemSpec,

  /// The type of the entry. For details, see [`EntryType`](#entrytype).
  final pulumi.Input<EntryType?>? type,

  /// Resource usage statistics.
  final pulumi.Input<GoogleCloudDatacatalogV1UsageSignal?>? usageSignal,

  /// Indicates the entry's source system that Data Catalog doesn't automatically integrate with. The `user_specified_system` string has the following limitations: * Is case insensitive. * Must begin with a letter or underscore. * Can only contain letters, numbers, and underscores. * Must be at least 1 character and at most 64 characters long.
  final pulumi.Input<String?>? userSpecifiedSystem,

  /// Custom entry type that doesn't match any of the values allowed for input and listed in the `EntryType` enum. When creating an entry, first check the type values in the enum. If there are no appropriate types for the new entry, provide a custom value, for example, `my_special_type`. The `user_specified_type` string has the following limitations: * Is case insensitive. * Must begin with a letter or underscore. * Can only contain letters, numbers, and underscores. * Must be at least 1 character and at most 64 characters long.
  final pulumi.Input<String?>? userSpecifiedType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessContext':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1BusinessContext,
            Map<String, dynamic>
          >(businessContext, (value) => value.toMap()),
      'cloudBigtableSystemSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1CloudBigtableSystemSpec,
            Map<String, dynamic>
          >(cloudBigtableSystemSpec, (value) => value.toMap()),
      'dataSourceConnectionSpec': ?dataSourceConnectionSpec,
      'databaseTableSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DatabaseTableSpec,
            Map<String, dynamic>
          >(databaseTableSpec, (value) => value.toMap()),
      'datasetSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DatasetSpec,
            Map<String, dynamic>
          >(datasetSpec, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'entryGroupId': entryGroupId,
      'entryId': entryId,
      'filesetSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1FilesetSpec,
            Map<String, dynamic>
          >(filesetSpec, (value) => value.toMap()),
      'fullyQualifiedName': ?fullyQualifiedName,
      'gcsFilesetSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1GcsFilesetSpec,
            Map<String, dynamic>
          >(gcsFilesetSpec, (value) => value.toMap()),
      'labels': ?labels,
      'linkedResource': ?linkedResource,
      'location': ?location,
      'lookerSystemSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1LookerSystemSpec,
            Map<String, dynamic>
          >(lookerSystemSpec, (value) => value.toMap()),
      'modelSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1ModelSpec,
            Map<String, dynamic>
          >(modelSpec, (value) => value.toMap()),
      'project': ?project,
      'routineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1RoutineSpec,
            Map<String, dynamic>
          >(routineSpec, (value) => value.toMap()),
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1Schema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'serviceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1ServiceSpec,
            Map<String, dynamic>
          >(serviceSpec, (value) => value.toMap()),
      'sourceSystemTimestamps':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1SystemTimestamps,
            Map<String, dynamic>
          >(sourceSystemTimestamps, (value) => value.toMap()),
      'sqlDatabaseSystemSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1SqlDatabaseSystemSpec,
            Map<String, dynamic>
          >(sqlDatabaseSystemSpec, (value) => value.toMap()),
      'type': ?pulumi.Input.mapOptionalInputValue<EntryType, String>(
        type,
        (value) => value.wireValue,
      ),
      'usageSignal':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1UsageSignal,
            Map<String, dynamic>
          >(usageSignal, (value) => value.toMap()),
      'userSpecifiedSystem': ?userSpecifiedSystem,
      'userSpecifiedType': ?userSpecifiedType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessContext: pulumi.decodeOptionalObjectInput(
        map['businessContext'],
        GoogleCloudDatacatalogV1BusinessContext.fromMap,
      ),
      cloudBigtableSystemSpec: pulumi.decodeOptionalObjectInput(
        map['cloudBigtableSystemSpec'],
        GoogleCloudDatacatalogV1CloudBigtableSystemSpec.fromMap,
      ),
      dataSourceConnectionSpec: pulumi.decodeOptionalInput(
        map['dataSourceConnectionSpec'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      databaseTableSpec: pulumi.decodeOptionalObjectInput(
        map['databaseTableSpec'],
        GoogleCloudDatacatalogV1DatabaseTableSpec.fromMap,
      ),
      datasetSpec: pulumi.decodeOptionalObjectInput(
        map['datasetSpec'],
        GoogleCloudDatacatalogV1DatasetSpec.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entryGroupId: pulumi.decodeInput(
        map['entryGroupId'],
        pulumi.decodeString,
      ),
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      filesetSpec: pulumi.decodeOptionalObjectInput(
        map['filesetSpec'],
        GoogleCloudDatacatalogV1FilesetSpec.fromMap,
      ),
      fullyQualifiedName: pulumi.decodeOptionalInput(
        map['fullyQualifiedName'],
        pulumi.decodeString,
      ),
      gcsFilesetSpec: pulumi.decodeOptionalObjectInput(
        map['gcsFilesetSpec'],
        GoogleCloudDatacatalogV1GcsFilesetSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linkedResource: pulumi.decodeOptionalInput(
        map['linkedResource'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lookerSystemSpec: pulumi.decodeOptionalObjectInput(
        map['lookerSystemSpec'],
        GoogleCloudDatacatalogV1LookerSystemSpec.fromMap,
      ),
      modelSpec: pulumi.decodeOptionalObjectInput(
        map['modelSpec'],
        GoogleCloudDatacatalogV1ModelSpec.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      routineSpec: pulumi.decodeOptionalObjectInput(
        map['routineSpec'],
        GoogleCloudDatacatalogV1RoutineSpec.fromMap,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        GoogleCloudDatacatalogV1Schema.fromMap,
      ),
      serviceSpec: pulumi.decodeOptionalObjectInput(
        map['serviceSpec'],
        GoogleCloudDatacatalogV1ServiceSpec.fromMap,
      ),
      sourceSystemTimestamps: pulumi.decodeOptionalObjectInput(
        map['sourceSystemTimestamps'],
        GoogleCloudDatacatalogV1SystemTimestamps.fromMap,
      ),
      sqlDatabaseSystemSpec: pulumi.decodeOptionalObjectInput(
        map['sqlDatabaseSystemSpec'],
        GoogleCloudDatacatalogV1SqlDatabaseSystemSpec.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(map['type'], EntryType.fromValue),
      usageSignal: pulumi.decodeOptionalObjectInput(
        map['usageSignal'],
        GoogleCloudDatacatalogV1UsageSignal.fromMap,
      ),
      userSpecifiedSystem: pulumi.decodeOptionalInput(
        map['userSpecifiedSystem'],
        pulumi.decodeString,
      ),
      userSpecifiedType: pulumi.decodeOptionalInput(
        map['userSpecifiedType'],
        pulumi.decodeString,
      ),
    );
  }
}
