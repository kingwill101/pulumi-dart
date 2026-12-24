// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_exposure_control_feature_value_args_doc}
/// Arguments for getExposureControlFeatureValue.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_exposure_control_feature_value_args_doc}
class const GetExposureControlFeatureValueArgs({
  /// The feature name.
  final pulumi.Input<String?>? featureName,

  /// The feature type.
  final pulumi.Input<String?>? featureType,

  /// The location identifier.
  required final pulumi.Input<String> locationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': ?featureName,
      'featureType': ?featureType,
      'locationId': locationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      featureType: pulumi.decodeOptionalInput(
        map['featureType'],
        pulumi.decodeString,
      ),
      locationId: pulumi.decodeInput(map['locationId'], pulumi.decodeString),
    );
  }
}
