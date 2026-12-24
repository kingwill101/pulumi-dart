// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_configuration_async_inference_config.dart';
import 'endpoint_configuration_data_capture_config.dart';
import 'endpoint_configuration_production_variant.dart';
import 'endpoint_configuration_shadow_production_variant.dart';

/// Input properties used for looking up and filtering EndpointConfiguration resources.
class const EndpointConfigurationState({
  /// ARN assigned by AWS to this endpoint configuration.
  final pulumi.Input<String?>? arn,

  /// How an endpoint performs asynchronous inference.
  final pulumi.Input<EndpointConfigurationAsyncInferenceConfig?>?
  asyncInferenceConfig,

  /// Parameters to capture input/output of SageMaker AI models endpoints. Fields are documented below.
  final pulumi.Input<EndpointConfigurationDataCaptureConfig?>?
  dataCaptureConfig,

  /// ARN of an IAM role that SageMaker AI can assume to perform actions on your behalf. Required when `modelName` is not specified in `productionVariants` to support Inference Components.
  final pulumi.Input<String?>? executionRoleArn,

  /// ARN of a AWS KMS key that SageMaker AI uses to encrypt data on the storage volume attached to the ML compute instance that hosts the endpoint.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the endpoint configuration. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`. If `namePrefix` is specified, `name` is populated with the full name.
  final pulumi.Input<String?>? name,

  /// Unique endpoint configuration name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// List each model that you want to host at this endpoint. See below.
  final pulumi.Input<List<EndpointConfigurationProductionVariant>?>?
  productionVariants,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Models that you want to host at this endpoint in shadow mode with production traffic replicated from the model specified on `productionVariants`. If you use this field, you can only specify one variant for `productionVariants` and one variant for `shadowProductionVariants`. See below (same arguments as `productionVariants`).
  final pulumi.Input<List<EndpointConfigurationShadowProductionVariant>?>?
  shadowProductionVariants,

  /// Mapping of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'asyncInferenceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointConfigurationAsyncInferenceConfig,
            Map<String, dynamic>
          >(asyncInferenceConfig, (value) => value.toMap()),
      'dataCaptureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointConfigurationDataCaptureConfig,
            Map<String, dynamic>
          >(dataCaptureConfig, (value) => value.toMap()),
      'executionRoleArn': ?executionRoleArn,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'productionVariants':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointConfigurationProductionVariant>,
            List<Map<String, dynamic>>
          >(
            productionVariants,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointConfigurationProductionVariant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'shadowProductionVariants':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointConfigurationShadowProductionVariant>,
            List<Map<String, dynamic>>
          >(
            shadowProductionVariants,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointConfigurationShadowProductionVariant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      asyncInferenceConfig: pulumi.decodeOptionalObjectInput(
        map['asyncInferenceConfig'],
        EndpointConfigurationAsyncInferenceConfig.fromMap,
      ),
      dataCaptureConfig: pulumi.decodeOptionalObjectInput(
        map['dataCaptureConfig'],
        EndpointConfigurationDataCaptureConfig.fromMap,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      productionVariants: pulumi.decodeOptionalInput(
        map['productionVariants'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointConfigurationProductionVariant.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shadowProductionVariants: pulumi.decodeOptionalInput(
        map['shadowProductionVariants'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointConfigurationShadowProductionVariant.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
