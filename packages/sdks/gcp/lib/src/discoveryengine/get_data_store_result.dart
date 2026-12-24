// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_store_advanced_site_search_config.dart';
import 'get_data_store_document_processing_config.dart';

/// Result data returned by getDataStore.
class const GetDataStoreResult({
  final bool? aclEnabled,
  final List<GetDataStoreAdvancedSiteSearchConfig>? advancedSiteSearchConfigs,
  final String? contentConfig,
  final bool? createAdvancedSiteSearch,
  final String? createTime,
  final String? dataStoreId,
  final String? defaultSchemaId,
  final String? deletionPolicy,
  final String? displayName,
  final List<GetDataStoreDocumentProcessingConfig>? documentProcessingConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? industryVertical,
  final String? kmsKeyName,
  final String? location,
  final String? name,
  final String? project,
  final bool? skipDefaultSchemaCreation,
  final List<String>? solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclEnabled': ?aclEnabled,
      'advancedSiteSearchConfigs': ?switch (advancedSiteSearchConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataStoreAdvancedSiteSearchConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'contentConfig': ?contentConfig,
      'createAdvancedSiteSearch': ?createAdvancedSiteSearch,
      'createTime': ?createTime,
      'dataStoreId': ?dataStoreId,
      'defaultSchemaId': ?defaultSchemaId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'documentProcessingConfigs': ?switch (documentProcessingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataStoreDocumentProcessingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'industryVertical': ?industryVertical,
      'kmsKeyName': ?kmsKeyName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'skipDefaultSchemaCreation': ?skipDefaultSchemaCreation,
      'solutionTypes': ?solutionTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclEnabled: pulumi.decodeOptional(map['aclEnabled'], pulumi.decodeBool),
      advancedSiteSearchConfigs: pulumi.decodeOptional(
        map['advancedSiteSearchConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreAdvancedSiteSearchConfig.fromMap,
        ),
      ),
      contentConfig: pulumi.decodeOptional(
        map['contentConfig'],
        pulumi.decodeString,
      ),
      createAdvancedSiteSearch: pulumi.decodeOptional(
        map['createAdvancedSiteSearch'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataStoreId: pulumi.decodeOptional(
        map['dataStoreId'],
        pulumi.decodeString,
      ),
      defaultSchemaId: pulumi.decodeOptional(
        map['defaultSchemaId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentProcessingConfigs: pulumi.decodeOptional(
        map['documentProcessingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreDocumentProcessingConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      industryVertical: pulumi.decodeOptional(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      skipDefaultSchemaCreation: pulumi.decodeOptional(
        map['skipDefaultSchemaCreation'],
        pulumi.decodeBool,
      ),
      solutionTypes: pulumi.decodeOptional(
        map['solutionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
