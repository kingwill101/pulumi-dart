// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FeatureV2 resources.
class const FeatureV2State({
  /// Name of the opt-in feature to enable. Valid values: `NETWORK_SCANNING`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? featureName,

  /// Current enablement status of the feature. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? featureStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': ?featureName,
      'featureStatus': ?featureStatus,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      featureStatus: pulumi.decodeOptionalInput(
        map['featureStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
