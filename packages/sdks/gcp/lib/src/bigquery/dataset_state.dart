// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_access.dart';
import 'dataset_default_encryption_configuration.dart';
import 'dataset_external_catalog_dataset_options.dart';
import 'dataset_external_dataset_reference.dart';

/// Input properties used for looking up and filtering Dataset resources.
class const DatasetState({
  /// An array of objects that define dataset access for one or more entities.
  /// Structure is documented below.
  final pulumi.Input<List<DatasetAccess>?>? accesses,

  /// The time when this dataset was created, in milliseconds since the
  /// epoch.
  final pulumi.Input<int?>? creationTime,

  /// A unique ID for this dataset, without the project name. The ID
  /// must contain only letters (a-z, A-Z), numbers (0-9), or
  /// underscores (_). The maximum length is 1,024 characters.
  final pulumi.Input<String?>? datasetId,

  /// Defines the default collation specification of future tables created
  /// in the dataset. If a table is created in this dataset without table-level
  /// default collation, then the table inherits the dataset default collation,
  /// which is applied to the string fields that do not have explicit collation
  /// specified. A change to this field affects only tables created afterwards,
  /// and does not alter the existing tables.
  /// The following values are supported:
  /// - 'und:ci': undetermined locale, case insensitive.
  /// - '': empty string. Default to case-sensitive behavior.
  final pulumi.Input<String?>? defaultCollation,

  /// The default encryption key for all tables in the dataset. Once this property is set,
  /// all newly-created partitioned tables in the dataset will have encryption key set to
  /// this value, unless table creation request (or query) overrides the key.
  /// Structure is documented below.
  final pulumi.Input<DatasetDefaultEncryptionConfiguration?>?
  defaultEncryptionConfiguration,

  /// The default partition expiration for all partitioned tables in
  /// the dataset, in milliseconds.
  /// Once this property is set, all newly-created partitioned tables in
  /// the dataset will have an `expirationMs` property in the `timePartitioning`
  /// settings set to this value, and changing the value will only
  /// affect new tables, not existing ones. The storage in a partition will
  /// have an expiration time of its partition time plus this value.
  /// Setting this property overrides the use of `defaultTableExpirationMs`
  /// for partitioned tables: only one of `defaultTableExpirationMs` and
  /// `defaultPartitionExpirationMs` will be used for any new partitioned
  /// table. If you provide an explicit `timePartitioning.expirationMs` when
  /// creating or updating a partitioned table, that value takes precedence
  /// over the default partition expiration time indicated by this property.
  final pulumi.Input<int?>? defaultPartitionExpirationMs,

  /// Defines the default rounding mode specification of new tables created
  /// within this dataset. During table creation, if this field is specified,
  /// the table within this dataset will inherit the default rounding mode of
  /// the dataset. Setting the default rounding mode on a table overrides this
  /// specification. Existing tables in the dataset are unaffected. If columns
  /// are defined during that table creation, they will immediately inherit the
  /// table's default rounding mode, unless otherwise specified.
  /// Possible values are: `ROUND_HALF_AWAY_FROM_ZERO`, `ROUND_HALF_EVEN`.
  final pulumi.Input<String?>? defaultRoundingMode,

  /// The default lifetime of all tables in the dataset, in milliseconds.
  /// The minimum value is 3600000 milliseconds (one hour).
  /// Once this property is set, all newly-created tables in the dataset
  /// will have an `expirationTime` property set to the creation time plus
  /// the value in this property, and changing the value will only affect
  /// new tables, not existing ones. When the `expirationTime` for a given
  /// table is reached, that table will be deleted automatically.
  /// If a table's `expirationTime` is modified or removed before the
  /// table expires, or if you provide an explicit `expirationTime` when
  /// creating a table, that value takes precedence over the default
  /// expiration time indicated by this property.
  final pulumi.Input<int?>? defaultTableExpirationMs,

  /// If set to `true`, delete all the tables in the
  /// dataset when destroying the resource; otherwise,
  /// destroying the resource will fail if tables are present.
  final pulumi.Input<bool?>? deleteContentsOnDestroy,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-friendly description of the dataset
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// A hash of the resource.
  final pulumi.Input<String?>? etag,

  /// Options defining open source compatible datasets living in the BigQuery catalog. Contains
  /// metadata of open source database, schema or namespace represented by the current dataset.
  /// Structure is documented below.
  final pulumi.Input<DatasetExternalCatalogDatasetOptions?>?
  externalCatalogDatasetOptions,

  /// Information about the external metadata storage where the dataset is defined.
  /// Structure is documented below.
  final pulumi.Input<DatasetExternalDatasetReference?>?
  externalDatasetReference,

  /// A descriptive name for the dataset
  final pulumi.Input<String?>? friendlyName,

  /// TRUE if the dataset and its table names are case-insensitive, otherwise FALSE.
  /// By default, this is FALSE, which means the dataset and its table names are
  /// case-sensitive. This field does not affect routine references.
  final pulumi.Input<bool?>? isCaseInsensitive,

  /// The labels associated with this dataset. You can use these to
  /// organize and group your datasets.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The date when this dataset or any of its tables was last modified, in
  /// milliseconds since the epoch.
  final pulumi.Input<int?>? lastModifiedTime,

  /// The geographic location where the dataset should reside.
  /// See [official docs](https://cloud.google.com/bigquery/docs/dataset-locations).
  /// There are two types of locations, regional or multi-regional. A regional
  /// location is a specific geographic place, such as Tokyo, and a multi-regional
  /// location is a large geographic area, such as the United States, that
  /// contains at least two geographic places.
  /// The default value is multi-regional location `US`.
  /// Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Defines the time travel window in hours. The value can be from 48 to 168 hours (2 to 7 days).
  final pulumi.Input<String?>? maxTimeTravelHours,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The tags attached to this table. Tag keys are globally unique. Tag key is expected to be
  /// in the namespaced format, for example "123456789012/environment" where 123456789012 is the
  /// ID of the parent organization or project resource for this tag key. Tag value is expected
  /// to be the short name, for example "Production". See [Tag definitions](https://cloud.google.com/iam/docs/tags-access-control#definitions)
  /// for more details.
  final pulumi.Input<Map<String, String>?>? resourceTags,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// Specifies the storage billing model for the dataset.
  /// Set this flag value to LOGICAL to use logical bytes for storage billing,
  /// or to PHYSICAL to use physical bytes instead.
  /// LOGICAL is the default if this flag isn't specified.
  final pulumi.Input<String?>? storageBillingModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accesses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetAccess>,
            List<Map<String, dynamic>>
          >(
            accesses,
            (value) =>
                pulumi.Input.encodeList<DatasetAccess, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'creationTime': ?creationTime,
      'datasetId': ?datasetId,
      'defaultCollation': ?defaultCollation,
      'defaultEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetDefaultEncryptionConfiguration,
            Map<String, dynamic>
          >(defaultEncryptionConfiguration, (value) => value.toMap()),
      'defaultPartitionExpirationMs': ?defaultPartitionExpirationMs,
      'defaultRoundingMode': ?defaultRoundingMode,
      'defaultTableExpirationMs': ?defaultTableExpirationMs,
      'deleteContentsOnDestroy': ?deleteContentsOnDestroy,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'externalCatalogDatasetOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetExternalCatalogDatasetOptions,
            Map<String, dynamic>
          >(externalCatalogDatasetOptions, (value) => value.toMap()),
      'externalDatasetReference':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetExternalDatasetReference,
            Map<String, dynamic>
          >(externalDatasetReference, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'isCaseInsensitive': ?isCaseInsensitive,
      'labels': ?labels,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'maxTimeTravelHours': ?maxTimeTravelHours,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resourceTags': ?resourceTags,
      'selfLink': ?selfLink,
      'storageBillingModel': ?storageBillingModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accesses: pulumi.decodeOptionalInput(
        map['accesses'],
        (value) => pulumi.decodeObjectList(value, DatasetAccess.fromMap),
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeInt,
      ),
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      defaultCollation: pulumi.decodeOptionalInput(
        map['defaultCollation'],
        pulumi.decodeString,
      ),
      defaultEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['defaultEncryptionConfiguration'],
        DatasetDefaultEncryptionConfiguration.fromMap,
      ),
      defaultPartitionExpirationMs: pulumi.decodeOptionalInput(
        map['defaultPartitionExpirationMs'],
        pulumi.decodeInt,
      ),
      defaultRoundingMode: pulumi.decodeOptionalInput(
        map['defaultRoundingMode'],
        pulumi.decodeString,
      ),
      defaultTableExpirationMs: pulumi.decodeOptionalInput(
        map['defaultTableExpirationMs'],
        pulumi.decodeInt,
      ),
      deleteContentsOnDestroy: pulumi.decodeOptionalInput(
        map['deleteContentsOnDestroy'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      externalCatalogDatasetOptions: pulumi.decodeOptionalObjectInput(
        map['externalCatalogDatasetOptions'],
        DatasetExternalCatalogDatasetOptions.fromMap,
      ),
      externalDatasetReference: pulumi.decodeOptionalObjectInput(
        map['externalDatasetReference'],
        DatasetExternalDatasetReference.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      isCaseInsensitive: pulumi.decodeOptionalInput(
        map['isCaseInsensitive'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxTimeTravelHours: pulumi.decodeOptionalInput(
        map['maxTimeTravelHours'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      storageBillingModel: pulumi.decodeOptionalInput(
        map['storageBillingModel'],
        pulumi.decodeString,
      ),
    );
  }
}
