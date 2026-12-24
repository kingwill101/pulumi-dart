// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_feature_group_feature_aiplatform_v1beta1_args_doc}
/// Arguments for getFeatureGroupFeature.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_feature_group_feature_aiplatform_v1beta1_args_doc}
class const GetFeatureGroupFeatureAiplatformV1beta1Args({
  required final pulumi.Input<String> featureGroupId,
  required final pulumi.Input<String> featureId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureGroupId': featureGroupId,
      'featureId': featureId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureGroupId: pulumi.decodeInput(
        map['featureGroupId'],
        pulumi.decodeString,
      ),
      featureId: pulumi.decodeInput(map['featureId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
