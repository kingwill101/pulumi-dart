// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_feature_store_feature_aiplatform_v1beta1_args_doc}
/// Arguments for getFeatureStoreFeature.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_feature_store_feature_aiplatform_v1beta1_args_doc}
class const GetFeatureStoreFeatureAiplatformV1beta1Args({
  required final pulumi.Input<String> entityTypeId,
  required final pulumi.Input<String> featureId,
  required final pulumi.Input<String> featurestoreId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityTypeId': entityTypeId,
      'featureId': featureId,
      'featurestoreId': featurestoreId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityTypeId: pulumi.decodeInput(
        map['entityTypeId'],
        pulumi.decodeString,
      ),
      featureId: pulumi.decodeInput(map['featureId'], pulumi.decodeString),
      featurestoreId: pulumi.decodeInput(
        map['featurestoreId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
