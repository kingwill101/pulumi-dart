// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_configuration_distribution_ami_distribution_configuration.dart';
import 'get_distribution_configuration_distribution_container_distribution_configuration.dart';
import 'get_distribution_configuration_distribution_fast_launch_configuration.dart';
import 'get_distribution_configuration_distribution_launch_template_configuration.dart';
import 'get_distribution_configuration_distribution_s3_export_configuration.dart';
import 'get_distribution_configuration_distribution_ssm_parameter_configuration.dart';

class const GetDistributionConfigurationDistribution({
  /// Nested list of AMI distribution configuration.
  required final pulumi.Input<
    List<GetDistributionConfigurationDistributionAmiDistributionConfiguration>
  >
  amiDistributionConfigurations,

  /// Nested list of container distribution configurations.
  required final pulumi.Input<
    List<
      GetDistributionConfigurationDistributionContainerDistributionConfiguration
    >
  >
  containerDistributionConfigurations,

  /// Nested list of Windows faster-launching configurations to use for AMI distribution.
  required final pulumi.Input<
    List<GetDistributionConfigurationDistributionFastLaunchConfiguration>
  >
  fastLaunchConfigurations,

  /// Nested list of launch template configurations.
  required final pulumi.Input<
    List<GetDistributionConfigurationDistributionLaunchTemplateConfiguration>
  >
  launchTemplateConfigurations,

  /// Set of ARNs of License Manager License Configurations.
  required final pulumi.Input<List<String>> licenseConfigurationArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,

  /// Nested list of S3 export configuration.
  required final pulumi.Input<
    List<GetDistributionConfigurationDistributionS3ExportConfiguration>
  >
  s3ExportConfigurations,

  /// Nested list of SSM parameter configuration.
  required final pulumi.Input<
    List<GetDistributionConfigurationDistributionSsmParameterConfiguration>
  >
  ssmParameterConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiDistributionConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionAmiDistributionConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            amiDistributionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionAmiDistributionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerDistributionConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionContainerDistributionConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            containerDistributionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionContainerDistributionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fastLaunchConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionFastLaunchConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            fastLaunchConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionFastLaunchConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchTemplateConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionLaunchTemplateConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            launchTemplateConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionLaunchTemplateConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'licenseConfigurationArns': licenseConfigurationArns,
      'region': region,
      's3ExportConfigurations':
          pulumi.Input.mapInputValue<
            List<GetDistributionConfigurationDistributionS3ExportConfiguration>,
            List<Map<String, dynamic>>
          >(
            s3ExportConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionS3ExportConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ssmParameterConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionSsmParameterConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            ssmParameterConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionSsmParameterConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiDistributionConfigurations: pulumi.decodeInput(
        map['amiDistributionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionAmiDistributionConfiguration
              .fromMap,
        ),
      ),
      containerDistributionConfigurations: pulumi.decodeInput(
        map['containerDistributionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionContainerDistributionConfiguration
              .fromMap,
        ),
      ),
      fastLaunchConfigurations: pulumi.decodeInput(
        map['fastLaunchConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionFastLaunchConfiguration
              .fromMap,
        ),
      ),
      launchTemplateConfigurations: pulumi.decodeInput(
        map['launchTemplateConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionLaunchTemplateConfiguration
              .fromMap,
        ),
      ),
      licenseConfigurationArns: pulumi.decodeInput(
        map['licenseConfigurationArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      s3ExportConfigurations: pulumi.decodeInput(
        map['s3ExportConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionS3ExportConfiguration.fromMap,
        ),
      ),
      ssmParameterConfigurations: pulumi.decodeInput(
        map['ssmParameterConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionSsmParameterConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
