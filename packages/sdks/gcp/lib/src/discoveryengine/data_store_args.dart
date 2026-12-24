// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_store_advanced_site_search_config.dart';
import 'data_store_document_processing_config.dart';

/// {@template pulumi_discoveryengine_data_store_data_store_args_doc}
/// The set of arguments for DataStore.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_data_store_data_store_args_doc}
class const DataStoreArgs({
  /// Immutable. Whether data in the DataStore has ACL information. If set to `true`,
  /// the source data must have ACL. ACL will be ingested when data is ingested by
  /// DocumentService.ImportDocuments methods. When ACL is enabled for the DataStore,
  /// Document can't be accessed by calling DocumentService.GetDocument or
  /// DocumentService.ListDocuments. Currently ACL is only supported in the `GENERIC`
  /// industry vertical with non-`PUBLIC_WEBSITE` content config.
  final pulumi.Input<bool?>? aclEnabled,

  /// Configuration data for advance site search.
  /// Structure is documented below.
  final pulumi.Input<DataStoreAdvancedSiteSearchConfig?>?
  advancedSiteSearchConfig,

  /// The content config of the data store.
  /// Possible values are: `NO_CONTENT`, `CONTENT_REQUIRED`, `PUBLIC_WEBSITE`.
  final pulumi.Input<String?>? contentConfig,

  /// If true, an advanced data store for site search will be created. If the
  /// data store is not configured as site search (GENERIC vertical and
  /// PUBLIC_WEBSITE contentConfig), this flag will be ignored.
  final pulumi.Input<bool?>? createAdvancedSiteSearch,

  /// The unique id of the data store.
  required final pulumi.Input<String> dataStoreId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the data store. This field must be a UTF-8 encoded
  /// string with a length limit of 128 characters.
  required final pulumi.Input<String> displayName,

  /// Configuration for Document understanding and enrichment.
  /// Structure is documented below.
  final pulumi.Input<DataStoreDocumentProcessingConfig?>?
  documentProcessingConfig,

  /// The industry vertical that the data store registers.
  /// Possible values are: `GENERIC`, `MEDIA`, `HEALTHCARE_FHIR`.
  required final pulumi.Input<String> industryVertical,

  /// KMS key resource name which will be used to encrypt resources:
  /// `/{project}/locations/{location}/keyRings/{keyRing}/cryptoKeys/{keyId}`
  /// The KMS key to be used to protect this DataStore at creation time. Must be
  /// set for requests that need to comply with CMEK Org Policy protections.
  /// If this field is set and processed successfully, the DataStore will be
  /// protected by the KMS key, as indicated in the cmekConfig field.
  final pulumi.Input<String?>? kmsKeyName,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A boolean flag indicating whether to skip the default schema creation for
  /// the data store. Only enable this flag if you are certain that the default
  /// schema is incompatible with your use case.
  /// If set to true, you must manually create a schema for the data store
  /// before any documents can be ingested.
  /// This flag cannot be specified if `data_store.starting_schema` is
  /// specified.
  final pulumi.Input<bool?>? skipDefaultSchemaCreation,

  /// The solutions that the data store enrolls.
  /// Each value may be one of: `SOLUTION_TYPE_RECOMMENDATION`, `SOLUTION_TYPE_SEARCH`, `SOLUTION_TYPE_CHAT`, `SOLUTION_TYPE_GENERATIVE_CHAT`.
  final pulumi.Input<List<String>?>? solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclEnabled': ?aclEnabled,
      'advancedSiteSearchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataStoreAdvancedSiteSearchConfig,
            Map<String, dynamic>
          >(advancedSiteSearchConfig, (value) => value.toMap()),
      'contentConfig': ?contentConfig,
      'createAdvancedSiteSearch': ?createAdvancedSiteSearch,
      'dataStoreId': dataStoreId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'documentProcessingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataStoreDocumentProcessingConfig,
            Map<String, dynamic>
          >(documentProcessingConfig, (value) => value.toMap()),
      'industryVertical': industryVertical,
      'kmsKeyName': ?kmsKeyName,
      'location': location,
      'project': ?project,
      'skipDefaultSchemaCreation': ?skipDefaultSchemaCreation,
      'solutionTypes': ?solutionTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclEnabled: pulumi.decodeOptionalInput(
        map['aclEnabled'],
        pulumi.decodeBool,
      ),
      advancedSiteSearchConfig: pulumi.decodeOptionalObjectInput(
        map['advancedSiteSearchConfig'],
        DataStoreAdvancedSiteSearchConfig.fromMap,
      ),
      contentConfig: pulumi.decodeOptionalInput(
        map['contentConfig'],
        pulumi.decodeString,
      ),
      createAdvancedSiteSearch: pulumi.decodeOptionalInput(
        map['createAdvancedSiteSearch'],
        pulumi.decodeBool,
      ),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      documentProcessingConfig: pulumi.decodeOptionalObjectInput(
        map['documentProcessingConfig'],
        DataStoreDocumentProcessingConfig.fromMap,
      ),
      industryVertical: pulumi.decodeInput(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      skipDefaultSchemaCreation: pulumi.decodeOptionalInput(
        map['skipDefaultSchemaCreation'],
        pulumi.decodeBool,
      ),
      solutionTypes: pulumi.decodeOptionalInput(
        map['solutionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
