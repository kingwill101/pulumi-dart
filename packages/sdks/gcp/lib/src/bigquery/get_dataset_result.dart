// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dataset_access.dart';
import 'get_dataset_default_encryption_configuration.dart';
import 'get_dataset_external_catalog_dataset_option.dart';
import 'get_dataset_external_dataset_reference.dart';

/// Result data returned by getDataset.
class const GetDatasetResult({
  final List<GetDatasetAccess>? accesses,
  final int? creationTime,
  final String? datasetId,
  final String? defaultCollation,
  final List<GetDatasetDefaultEncryptionConfiguration>?
  defaultEncryptionConfigurations,
  final int? defaultPartitionExpirationMs,
  final String? defaultRoundingMode,
  final int? defaultTableExpirationMs,
  final bool? deleteContentsOnDestroy,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? etag,
  final List<GetDatasetExternalCatalogDatasetOption>?
  externalCatalogDatasetOptions,
  final List<GetDatasetExternalDatasetReference>? externalDatasetReferences,
  final String? friendlyName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? isCaseInsensitive,
  final Map<String, String>? labels,
  final int? lastModifiedTime,
  final String? location,
  final String? maxTimeTravelHours,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final Map<String, String>? resourceTags,
  final String? selfLink,
  final String? storageBillingModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accesses': ?switch (accesses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDatasetAccess, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'creationTime': ?creationTime,
      'datasetId': ?datasetId,
      'defaultCollation': ?defaultCollation,
      'defaultEncryptionConfigurations':
          ?switch (defaultEncryptionConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetDatasetDefaultEncryptionConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'defaultPartitionExpirationMs': ?defaultPartitionExpirationMs,
      'defaultRoundingMode': ?defaultRoundingMode,
      'defaultTableExpirationMs': ?defaultTableExpirationMs,
      'deleteContentsOnDestroy': ?deleteContentsOnDestroy,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'externalCatalogDatasetOptions': ?switch (externalCatalogDatasetOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatasetExternalCatalogDatasetOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'externalDatasetReferences': ?switch (externalDatasetReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatasetExternalDatasetReference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'friendlyName': ?friendlyName,
      'id': ?id,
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
      accesses: pulumi.decodeOptional(
        map['accesses'],
        (value) => pulumi.decodeObjectList(value, GetDatasetAccess.fromMap),
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeInt,
      ),
      datasetId: pulumi.decodeOptional(map['datasetId'], pulumi.decodeString),
      defaultCollation: pulumi.decodeOptional(
        map['defaultCollation'],
        pulumi.decodeString,
      ),
      defaultEncryptionConfigurations: pulumi.decodeOptional(
        map['defaultEncryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatasetDefaultEncryptionConfiguration.fromMap,
        ),
      ),
      defaultPartitionExpirationMs: pulumi.decodeOptional(
        map['defaultPartitionExpirationMs'],
        pulumi.decodeInt,
      ),
      defaultRoundingMode: pulumi.decodeOptional(
        map['defaultRoundingMode'],
        pulumi.decodeString,
      ),
      defaultTableExpirationMs: pulumi.decodeOptional(
        map['defaultTableExpirationMs'],
        pulumi.decodeInt,
      ),
      deleteContentsOnDestroy: pulumi.decodeOptional(
        map['deleteContentsOnDestroy'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      externalCatalogDatasetOptions: pulumi.decodeOptional(
        map['externalCatalogDatasetOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatasetExternalCatalogDatasetOption.fromMap,
        ),
      ),
      externalDatasetReferences: pulumi.decodeOptional(
        map['externalDatasetReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatasetExternalDatasetReference.fromMap,
        ),
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isCaseInsensitive: pulumi.decodeOptional(
        map['isCaseInsensitive'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxTimeTravelHours: pulumi.decodeOptional(
        map['maxTimeTravelHours'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceTags: pulumi.decodeOptional(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      storageBillingModel: pulumi.decodeOptional(
        map['storageBillingModel'],
        pulumi.decodeString,
      ),
    );
  }
}
