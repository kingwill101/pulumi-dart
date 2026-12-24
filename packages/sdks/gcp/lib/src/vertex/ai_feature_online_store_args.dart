// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_feature_online_store_bigtable.dart';
import 'ai_feature_online_store_dedicated_serving_endpoint.dart';
import 'ai_feature_online_store_embedding_management.dart';
import 'ai_feature_online_store_encryption_spec.dart';

/// {@template pulumi_vertex_ai_feature_online_store_ai_feature_online_store_args_doc}
/// The set of arguments for AiFeatureOnlineStore.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_feature_online_store_ai_feature_online_store_args_doc}
class const AiFeatureOnlineStoreArgs({
  /// Settings for Cloud Bigtable instance that will be created to serve featureValues for all FeatureViews under this FeatureOnlineStore.
  /// Structure is documented below.
  final pulumi.Input<AiFeatureOnlineStoreBigtable?>? bigtable,

  /// The dedicated serving endpoint for this FeatureOnlineStore, which is different from common vertex service endpoint. Only need to be set when you choose Optimized storage type or enable EmbeddingManagement. Will use public endpoint by default.
  /// Structure is documented below.
  final pulumi.Input<AiFeatureOnlineStoreDedicatedServingEndpoint?>?
  dedicatedServingEndpoint,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// (Optional, Beta, Deprecated)
  /// The settings for embedding management in FeatureOnlineStore. Embedding management can only be set for BigTable. It is enabled by default for optimized storagetype.
  /// Structure is documented below.
  ///
  /// &gt; **Warning:** `embeddingManagement` is deprecated. This field is no longer needed anymore and embedding management is automatically enabled when specifying Optimized storage type
  final pulumi.Input<AiFeatureOnlineStoreEmbeddingManagement?>?
  embeddingManagement,

  /// If set, both of the online and offline data storage will be secured by this key.
  /// Structure is documented below.
  final pulumi.Input<AiFeatureOnlineStoreEncryptionSpec?>? encryptionSpec,

  /// If set to true, any FeatureViews and Features for this FeatureOnlineStore will also be deleted.
  final pulumi.Input<bool?>? forceDestroy,

  /// The labels with user-defined metadata to organize your feature online stores.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The resource name of the Feature Online Store. This value may be up to 60 characters, and valid characters are [a-z0-9_]. The first character cannot be a number.
  final pulumi.Input<String?>? name,

  /// (Optional, Deprecated)
  /// Settings for the Optimized store that will be created to serve featureValues for all FeatureViews under this FeatureOnlineStore
  ///
  /// &gt; **Warning:** `optimized` is deprecated because Vertex AI Feature Store Optimized online serving is deprecated and new FeatureOnlineStore creation is no longer supported. Use `bigtable` for online serving instead.
  final pulumi.Input<Map<String, dynamic>?>? optimized,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of feature online store. eg us-central1
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigtable':
          ?pulumi.Input.mapOptionalInputValue<
            AiFeatureOnlineStoreBigtable,
            Map<String, dynamic>
          >(bigtable, (value) => value.toMap()),
      'dedicatedServingEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AiFeatureOnlineStoreDedicatedServingEndpoint,
            Map<String, dynamic>
          >(dedicatedServingEndpoint, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'embeddingManagement':
          ?pulumi.Input.mapOptionalInputValue<
            AiFeatureOnlineStoreEmbeddingManagement,
            Map<String, dynamic>
          >(embeddingManagement, (value) => value.toMap()),
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiFeatureOnlineStoreEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'forceDestroy': ?forceDestroy,
      'labels': ?labels,
      'name': ?name,
      'optimized': ?optimized,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigtable: pulumi.decodeOptionalObjectInput(
        map['bigtable'],
        AiFeatureOnlineStoreBigtable.fromMap,
      ),
      dedicatedServingEndpoint: pulumi.decodeOptionalObjectInput(
        map['dedicatedServingEndpoint'],
        AiFeatureOnlineStoreDedicatedServingEndpoint.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      embeddingManagement: pulumi.decodeOptionalObjectInput(
        map['embeddingManagement'],
        AiFeatureOnlineStoreEmbeddingManagement.fromMap,
      ),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiFeatureOnlineStoreEncryptionSpec.fromMap,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optimized: pulumi.decodeOptionalInput(
        map['optimized'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
