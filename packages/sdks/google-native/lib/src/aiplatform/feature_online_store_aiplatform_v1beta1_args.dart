// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_online_store_bigtable.dart';
import 'google_cloud_aiplatform_v1beta1_feature_online_store_dedicated_serving_endpoint.dart';
import 'google_cloud_aiplatform_v1beta1_feature_online_store_embedding_management.dart';

/// {@template pulumi_aiplatform_v1beta1_feature_online_store_aiplatform_v1beta1_args_doc}
/// The set of arguments for FeatureOnlineStore.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_feature_online_store_aiplatform_v1beta1_args_doc}
class const FeatureOnlineStoreAiplatformV1beta1Args({
  /// Contains settings for the Cloud Bigtable instance that will be created to serve featureValues for all FeatureViews under this FeatureOnlineStore.
  final pulumi.Input<GoogleCloudAiplatformV1beta1FeatureOnlineStoreBigtable?>?
  bigtable,

  /// Optional. The dedicated serving endpoint for this FeatureOnlineStore, which is different from common Vertex service endpoint.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureOnlineStoreDedicatedServingEndpoint?
  >?
  dedicatedServingEndpoint,

  /// Optional. The settings for embedding management in FeatureOnlineStore.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureOnlineStoreEmbeddingManagement?
  >?
  embeddingManagement,

  /// Optional. Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,

  /// Required. The ID to use for this FeatureOnlineStore, which will become the final component of the FeatureOnlineStore's resource name. This value may be up to 60 characters, and valid characters are `[a-z0-9_]`. The first character cannot be a number. The value must be unique within the project and location.
  required final pulumi.Input<String> featureOnlineStoreId,

  /// Optional. The labels with user-defined metadata to organize your FeatureOnlineStore. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information on and examples of labels. No more than 64 user labels can be associated with one FeatureOnlineStore(System labels are excluded)." System reserved label keys are prefixed with "aiplatform.googleapis.com/" and are immutable.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Contains settings for the Optimized store that will be created to serve featureValues for all FeatureViews under this FeatureOnlineStore. When choose Optimized storage type, need to set PrivateServiceConnectConfig.enable_private_service_connect to use private endpoint. Otherwise will use public endpoint by default.
  final pulumi.Input<Map<String, dynamic>?>? optimized,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigtable':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeatureOnlineStoreBigtable,
            Map<String, dynamic>
          >(bigtable, (value) => value.toMap()),
      'dedicatedServingEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeatureOnlineStoreDedicatedServingEndpoint,
            Map<String, dynamic>
          >(dedicatedServingEndpoint, (value) => value.toMap()),
      'embeddingManagement':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeatureOnlineStoreEmbeddingManagement,
            Map<String, dynamic>
          >(embeddingManagement, (value) => value.toMap()),
      'etag': ?etag,
      'featureOnlineStoreId': featureOnlineStoreId,
      'labels': ?labels,
      'location': ?location,
      'optimized': ?optimized,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigtable: pulumi.decodeOptionalObjectInput(
        map['bigtable'],
        GoogleCloudAiplatformV1beta1FeatureOnlineStoreBigtable.fromMap,
      ),
      dedicatedServingEndpoint: pulumi.decodeOptionalObjectInput(
        map['dedicatedServingEndpoint'],
        GoogleCloudAiplatformV1beta1FeatureOnlineStoreDedicatedServingEndpoint
            .fromMap,
      ),
      embeddingManagement: pulumi.decodeOptionalObjectInput(
        map['embeddingManagement'],
        GoogleCloudAiplatformV1beta1FeatureOnlineStoreEmbeddingManagement
            .fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      featureOnlineStoreId: pulumi.decodeInput(
        map['featureOnlineStoreId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      optimized: pulumi.decodeOptionalInput(
        map['optimized'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
