// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_lambda_access_point_configuration_transformation_configuration.dart';

class const ObjectLambdaAccessPointConfiguration({
  /// Allowed features. Valid values: `GetObject-Range`, `GetObject-PartNumber`, `HeadObject-Range`, `HeadObject-PartNumber`.
  final pulumi.Input<List<String>?>? allowedFeatures,

  /// Whether or not the CloudWatch metrics configuration is enabled.
  final pulumi.Input<bool?>? cloudWatchMetricsEnabled,

  /// Standard access point associated with the Object Lambda Access Point.
  required final pulumi.Input<String> supportingAccessPoint,

  /// List of transformation configurations for the Object Lambda Access Point. See `transformationConfiguration` Block below for more details.
  required final pulumi.Input<
    List<ObjectLambdaAccessPointConfigurationTransformationConfiguration>
  >
  transformationConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFeatures': ?allowedFeatures,
      'cloudWatchMetricsEnabled': ?cloudWatchMetricsEnabled,
      'supportingAccessPoint': supportingAccessPoint,
      'transformationConfigurations':
          pulumi.Input.mapInputValue<
            List<
              ObjectLambdaAccessPointConfigurationTransformationConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            transformationConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectLambdaAccessPointConfigurationTransformationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFeatures: pulumi.decodeOptionalInput(
        map['allowedFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cloudWatchMetricsEnabled: pulumi.decodeOptionalInput(
        map['cloudWatchMetricsEnabled'],
        pulumi.decodeBool,
      ),
      supportingAccessPoint: pulumi.decodeInput(
        map['supportingAccessPoint'],
        pulumi.decodeString,
      ),
      transformationConfigurations: pulumi.decodeInput(
        map['transformationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ObjectLambdaAccessPointConfigurationTransformationConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
