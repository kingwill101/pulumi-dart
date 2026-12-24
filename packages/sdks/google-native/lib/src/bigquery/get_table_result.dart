// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_lake_configuration_response.dart';
import 'clone_definition_response.dart';
import 'clustering_response.dart';
import 'encryption_configuration_response.dart';
import 'external_data_configuration_response.dart';
import 'materialized_view_definition_response.dart';
import 'model_definition_response.dart';
import 'range_partitioning_response.dart';
import 'snapshot_definition_response.dart';
import 'streamingbuffer_response.dart';
import 'table_constraints_response.dart';
import 'table_reference_response.dart';
import 'table_schema_response.dart';
import 'time_partitioning_response.dart';
import 'view_definition_response.dart';

/// Result data returned by getTable.
class const GetTableResult({
  /// [Optional] Specifies the configuration of a BigLake managed table.
  final BigLakeConfigurationResponse? biglakeConfiguration,

  /// Clone definition.
  final CloneDefinitionResponse? cloneDefinition,

  /// [Beta] Clustering specification for the table. Must be specified with partitioning, data in the table will be first partitioned and subsequently clustered.
  final ClusteringResponse? clustering,

  /// The time when this table was created, in milliseconds since the epoch.
  final String? creationTime,

  /// The default collation of the table.
  final String? defaultCollation,

  /// The default rounding mode of the table.
  final String? defaultRoundingMode,

  /// [Optional] A user-friendly description of this table.
  final String? description,

  /// Custom encryption configuration (e.g., Cloud KMS keys).
  final EncryptionConfigurationResponse? encryptionConfiguration,

  /// A hash of the table metadata. Used to ensure there were no concurrent modifications to the resource when attempting an update. Not guaranteed to change when the table contents or the fields numRows, numBytes, numLongTermBytes or lastModifiedTime change.
  final String? etag,

  /// [Optional] The time when this table expires, in milliseconds since the epoch. If not present, the table will persist indefinitely. Expired tables will be deleted and their storage reclaimed. The defaultTableExpirationMs property of the encapsulating dataset can be used to set a default expirationTime on newly created tables.
  final String? expirationTime,

  /// [Optional] Describes the data format, location, and other properties of a table stored outside of BigQuery. By defining these properties, the data source can then be queried as if it were a standard BigQuery table.
  final ExternalDataConfigurationResponse? externalDataConfiguration,

  /// [Optional] A descriptive name for this table.
  final String? friendlyName,

  /// The type of the resource.
  final String? kind,

  /// The labels associated with this table. You can use these to organize and group your tables. Label keys and values can be no longer than 63 characters, can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. Label values are optional. Label keys must start with a letter and each label in the list must have a different key.
  final Map<String, String>? labels,

  /// The time when this table was last modified, in milliseconds since the epoch.
  final String? lastModifiedTime,

  /// The geographic location where the table resides. This value is inherited from the dataset.
  final String? location,

  /// [Optional] Materialized view definition.
  final MaterializedViewDefinitionResponse? materializedView,

  /// [Optional] Max staleness of data that could be returned when table or materialized view is queried (formatted as Google SQL Interval type).
  final String? maxStaleness,

  /// [Output-only, Beta] Present iff this table represents a ML model. Describes the training information for the model, and it is required to run 'PREDICT' queries.
  final ModelDefinitionResponse? model,

  /// Number of logical bytes that are less than 90 days old.
  final String? numActiveLogicalBytes,

  /// Number of physical bytes less than 90 days old. This data is not kept in real time, and might be delayed by a few seconds to a few minutes.
  final String? numActivePhysicalBytes,

  /// The size of this table in bytes, excluding any data in the streaming buffer.
  final String? numBytes,

  /// The number of bytes in the table that are considered "long-term storage".
  final String? numLongTermBytes,

  /// Number of logical bytes that are more than 90 days old.
  final String? numLongTermLogicalBytes,

  /// Number of physical bytes more than 90 days old. This data is not kept in real time, and might be delayed by a few seconds to a few minutes.
  final String? numLongTermPhysicalBytes,

  /// The number of partitions present in the table or materialized view. This data is not kept in real time, and might be delayed by a few seconds to a few minutes.
  final String? numPartitions,

  /// [TrustedTester] The physical size of this table in bytes, excluding any data in the streaming buffer. This includes compression and storage used for time travel.
  final String? numPhysicalBytes,

  /// The number of rows of data in this table, excluding any data in the streaming buffer.
  final String? numRows,

  /// Number of physical bytes used by time travel storage (deleted or changed data). This data is not kept in real time, and might be delayed by a few seconds to a few minutes.
  final String? numTimeTravelPhysicalBytes,

  /// Total number of logical bytes in the table or materialized view.
  final String? numTotalLogicalBytes,

  /// The physical size of this table in bytes. This also includes storage used for time travel. This data is not kept in real time, and might be delayed by a few seconds to a few minutes.
  final String? numTotalPhysicalBytes,

  /// [TrustedTester] Range partitioning specification for this table. Only one of timePartitioning and rangePartitioning should be specified.
  final RangePartitioningResponse? rangePartitioning,

  /// [Optional] If set to true, queries over this table require a partition filter that can be used for partition elimination to be specified.
  final bool? requirePartitionFilter,

  /// [Optional] The tags associated with this table. Tag keys are globally unique. See additional information on [tags](https://cloud.google.com/iam/docs/tags-access-control#definitions). An object containing a list of "key": value pairs. The key is the namespaced friendly name of the tag key, e.g. "12345/environment" where 12345 is parent id. The value is the friendly short name of the tag value, e.g. "production".
  final Map<String, String>? resourceTags,

  /// [Optional] Describes the schema of this table.
  final TableSchemaResponse? schema,

  /// A URL that can be used to access this resource again.
  final String? selfLink,

  /// Snapshot definition.
  final SnapshotDefinitionResponse? snapshotDefinition,

  /// Contains information regarding this table's streaming buffer, if one is present. This field will be absent if the table is not being streamed to or if there is no data in the streaming buffer.
  final StreamingbufferResponse? streamingBuffer,

  /// [Optional] The table constraints on the table.
  final TableConstraintsResponse? tableConstraints,

  /// [Required] Reference describing the ID of this table.
  final TableReferenceResponse? tableReference,

  /// Time-based partitioning specification for this table. Only one of timePartitioning and rangePartitioning should be specified.
  final TimePartitioningResponse? timePartitioning,

  /// Describes the table type. The following values are supported: TABLE: A normal BigQuery table. VIEW: A virtual table defined by a SQL query. SNAPSHOT: An immutable, read-only table that is a copy of another table. [TrustedTester] MATERIALIZED_VIEW: SQL query whose result is persisted. EXTERNAL: A table that references data stored in an external storage system, such as Google Cloud Storage. The default value is TABLE.
  final String? type,

  /// [Optional] The view definition.
  final ViewDefinitionResponse? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biglakeConfiguration': ?biglakeConfiguration?.toMap(),
      'cloneDefinition': ?cloneDefinition?.toMap(),
      'clustering': ?clustering?.toMap(),
      'creationTime': ?creationTime,
      'defaultCollation': ?defaultCollation,
      'defaultRoundingMode': ?defaultRoundingMode,
      'description': ?description,
      'encryptionConfiguration': ?encryptionConfiguration?.toMap(),
      'etag': ?etag,
      'expirationTime': ?expirationTime,
      'externalDataConfiguration': ?externalDataConfiguration?.toMap(),
      'friendlyName': ?friendlyName,
      'kind': ?kind,
      'labels': ?labels,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'materializedView': ?materializedView?.toMap(),
      'maxStaleness': ?maxStaleness,
      'model': ?model?.toMap(),
      'numActiveLogicalBytes': ?numActiveLogicalBytes,
      'numActivePhysicalBytes': ?numActivePhysicalBytes,
      'numBytes': ?numBytes,
      'numLongTermBytes': ?numLongTermBytes,
      'numLongTermLogicalBytes': ?numLongTermLogicalBytes,
      'numLongTermPhysicalBytes': ?numLongTermPhysicalBytes,
      'numPartitions': ?numPartitions,
      'numPhysicalBytes': ?numPhysicalBytes,
      'numRows': ?numRows,
      'numTimeTravelPhysicalBytes': ?numTimeTravelPhysicalBytes,
      'numTotalLogicalBytes': ?numTotalLogicalBytes,
      'numTotalPhysicalBytes': ?numTotalPhysicalBytes,
      'rangePartitioning': ?rangePartitioning?.toMap(),
      'requirePartitionFilter': ?requirePartitionFilter,
      'resourceTags': ?resourceTags,
      'schema': ?schema?.toMap(),
      'selfLink': ?selfLink,
      'snapshotDefinition': ?snapshotDefinition?.toMap(),
      'streamingBuffer': ?streamingBuffer?.toMap(),
      'tableConstraints': ?tableConstraints?.toMap(),
      'tableReference': ?tableReference?.toMap(),
      'timePartitioning': ?timePartitioning?.toMap(),
      'type': ?type,
      'view': ?view?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biglakeConfiguration: pulumi.decodeNullableObject(
        map['biglakeConfiguration'],
        BigLakeConfigurationResponse.fromMap,
      ),
      cloneDefinition: pulumi.decodeNullableObject(
        map['cloneDefinition'],
        CloneDefinitionResponse.fromMap,
      ),
      clustering: pulumi.decodeNullableObject(
        map['clustering'],
        ClusteringResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      defaultCollation: pulumi.decodeOptional(
        map['defaultCollation'],
        pulumi.decodeString,
      ),
      defaultRoundingMode: pulumi.decodeOptional(
        map['defaultRoundingMode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeNullableObject(
        map['encryptionConfiguration'],
        EncryptionConfigurationResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      externalDataConfiguration: pulumi.decodeNullableObject(
        map['externalDataConfiguration'],
        ExternalDataConfigurationResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      materializedView: pulumi.decodeNullableObject(
        map['materializedView'],
        MaterializedViewDefinitionResponse.fromMap,
      ),
      maxStaleness: pulumi.decodeOptional(
        map['maxStaleness'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeNullableObject(
        map['model'],
        ModelDefinitionResponse.fromMap,
      ),
      numActiveLogicalBytes: pulumi.decodeOptional(
        map['numActiveLogicalBytes'],
        pulumi.decodeString,
      ),
      numActivePhysicalBytes: pulumi.decodeOptional(
        map['numActivePhysicalBytes'],
        pulumi.decodeString,
      ),
      numBytes: pulumi.decodeOptional(map['numBytes'], pulumi.decodeString),
      numLongTermBytes: pulumi.decodeOptional(
        map['numLongTermBytes'],
        pulumi.decodeString,
      ),
      numLongTermLogicalBytes: pulumi.decodeOptional(
        map['numLongTermLogicalBytes'],
        pulumi.decodeString,
      ),
      numLongTermPhysicalBytes: pulumi.decodeOptional(
        map['numLongTermPhysicalBytes'],
        pulumi.decodeString,
      ),
      numPartitions: pulumi.decodeOptional(
        map['numPartitions'],
        pulumi.decodeString,
      ),
      numPhysicalBytes: pulumi.decodeOptional(
        map['numPhysicalBytes'],
        pulumi.decodeString,
      ),
      numRows: pulumi.decodeOptional(map['numRows'], pulumi.decodeString),
      numTimeTravelPhysicalBytes: pulumi.decodeOptional(
        map['numTimeTravelPhysicalBytes'],
        pulumi.decodeString,
      ),
      numTotalLogicalBytes: pulumi.decodeOptional(
        map['numTotalLogicalBytes'],
        pulumi.decodeString,
      ),
      numTotalPhysicalBytes: pulumi.decodeOptional(
        map['numTotalPhysicalBytes'],
        pulumi.decodeString,
      ),
      rangePartitioning: pulumi.decodeNullableObject(
        map['rangePartitioning'],
        RangePartitioningResponse.fromMap,
      ),
      requirePartitionFilter: pulumi.decodeOptional(
        map['requirePartitionFilter'],
        pulumi.decodeBool,
      ),
      resourceTags: pulumi.decodeOptional(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schema: pulumi.decodeNullableObject(
        map['schema'],
        TableSchemaResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      snapshotDefinition: pulumi.decodeNullableObject(
        map['snapshotDefinition'],
        SnapshotDefinitionResponse.fromMap,
      ),
      streamingBuffer: pulumi.decodeNullableObject(
        map['streamingBuffer'],
        StreamingbufferResponse.fromMap,
      ),
      tableConstraints: pulumi.decodeNullableObject(
        map['tableConstraints'],
        TableConstraintsResponse.fromMap,
      ),
      tableReference: pulumi.decodeNullableObject(
        map['tableReference'],
        TableReferenceResponse.fromMap,
      ),
      timePartitioning: pulumi.decodeNullableObject(
        map['timePartitioning'],
        TimePartitioningResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      view: pulumi.decodeNullableObject(
        map['view'],
        ViewDefinitionResponse.fromMap,
      ),
    );
  }
}
