// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_exposure_control_feature_value_by_factory_args_doc}
/// Arguments for getExposureControlFeatureValueByFactory.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_exposure_control_feature_value_by_factory_args_doc}
class const GetExposureControlFeatureValueByFactoryArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The feature name.
  final pulumi.Input<String?>? featureName,

  /// The feature type.
  final pulumi.Input<String?>? featureType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'featureName': ?featureName,
      'featureType': ?featureType,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      featureType: pulumi.decodeOptionalInput(
        map['featureType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
