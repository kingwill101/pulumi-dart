// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityhub_feature_v2_feature_v2_args_doc}
/// The set of arguments for FeatureV2.
/// {@endtemplate}
/// {@macro pulumi_securityhub_feature_v2_feature_v2_args_doc}
class const FeatureV2Args({
  /// Name of the opt-in feature to enable. Valid values: `NETWORK_SCANNING`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> featureName,

  /// Current enablement status of the feature. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> featureStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': featureName,
      'featureStatus': featureStatus,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeInput(map['featureName'], pulumi.decodeString),
      featureStatus: pulumi.decodeInput(
        map['featureStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
