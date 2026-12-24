import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_online_store_args.dart';
import 'google_cloud_aiplatform_v1_feature_online_store_bigtable_response.dart';

/// Creates a new FeatureOnlineStore in a given project and location.
/// Auto-naming is currently not supported for this resource.
class FeatureOnlineStore extends pulumi.CustomResource {
  /// Contains settings for the Cloud Bigtable instance that will be created to serve featureValues for all FeatureViews under this FeatureOnlineStore.
  late final pulumi.Output<
    GoogleCloudAiplatformV1FeatureOnlineStoreBigtableResponse
  >
  bigtable;

  /// Timestamp when this FeatureOnlineStore was created.
  late final pulumi.Output<String> createTime;

  /// Optional. Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  late final pulumi.Output<String> etag;

  /// Required. The ID to use for this FeatureOnlineStore, which will become the final component of the FeatureOnlineStore's resource name. This value may be up to 60 characters, and valid characters are `[a-z0-9_]`. The first character cannot be a number. The value must be unique within the project and location.
  late final pulumi.Output<String> featureOnlineStoreId;

  /// Optional. The labels with user-defined metadata to organize your FeatureOnlineStore. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information on and examples of labels. No more than 64 user labels can be associated with one FeatureOnlineStore(System labels are excluded)." System reserved label keys are prefixed with "aiplatform.googleapis.com/" and are immutable.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Name of the FeatureOnlineStore. Format: `projects/{project}/locations/{location}/featureOnlineStores/{featureOnlineStore}`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// State of the featureOnlineStore.
  late final pulumi.Output<String> state;

  /// Timestamp when this FeatureOnlineStore was last updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [FeatureOnlineStore].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FeatureOnlineStore]. {@macro pulumi_aiplatform_v1_feature_online_store_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FeatureOnlineStore(
    String name, {
    FeatureOnlineStoreArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:aiplatform/v1:FeatureOnlineStore',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['featureOnlineStoreId', 'location', 'project'],
         ).merge(options),
       ) {
    bigtable =
        registerOutput<
          GoogleCloudAiplatformV1FeatureOnlineStoreBigtableResponse
        >(
          'bigtable',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudAiplatformV1FeatureOnlineStoreBigtableResponse.fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    etag = registerOutput<String>('etag');
    featureOnlineStoreId = registerOutput<String>('featureOnlineStoreId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [FeatureOnlineStore] resource.
  FeatureOnlineStore.reference(String urn)
    : super(
        'google-native:aiplatform/v1:FeatureOnlineStore',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    bigtable =
        registerOutput<
          GoogleCloudAiplatformV1FeatureOnlineStoreBigtableResponse
        >(
          'bigtable',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudAiplatformV1FeatureOnlineStoreBigtableResponse.fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    etag = registerOutput<String>('etag');
    featureOnlineStoreId = registerOutput<String>('featureOnlineStoreId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }
}
