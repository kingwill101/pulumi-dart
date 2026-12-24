// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_configuration_distribution_ami_distribution_configuration.dart';
import 'distribution_configuration_distribution_container_distribution_configuration.dart';
import 'distribution_configuration_distribution_fast_launch_configuration.dart';
import 'distribution_configuration_distribution_launch_template_configuration.dart';
import 'distribution_configuration_distribution_s3_export_configuration.dart';
import 'distribution_configuration_distribution_ssm_parameter_configuration.dart';

class const DistributionConfigurationDistribution({
  /// Configuration block with AMI distribution settings. Detailed below.
  final pulumi.Input<
    DistributionConfigurationDistributionAmiDistributionConfiguration?
  >?
  amiDistributionConfiguration,

  /// Configuration block with container distribution settings. Detailed below.
  final pulumi.Input<
    DistributionConfigurationDistributionContainerDistributionConfiguration?
  >?
  containerDistributionConfiguration,

  /// Set of Windows faster-launching configurations to use for AMI distribution. Detailed below.
  final pulumi.Input<
    List<DistributionConfigurationDistributionFastLaunchConfiguration>?
  >?
  fastLaunchConfigurations,

  /// Set of launch template configuration settings that apply to image distribution. Detailed below.
  final pulumi.Input<
    List<DistributionConfigurationDistributionLaunchTemplateConfiguration>?
  >?
  launchTemplateConfigurations,

  /// Set of ARNs of License Manager License Configurations.
  final pulumi.Input<List<String>?>? licenseConfigurationArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,

  /// Configuration block with S3 export settings. Detailed below.
  final pulumi.Input<
    DistributionConfigurationDistributionS3ExportConfiguration?
  >?
  s3ExportConfiguration,

  /// Configuration block with SSM parameter configuration to use as AMI ID output. Detailed below.
  final pulumi.Input<
    List<DistributionConfigurationDistributionSsmParameterConfiguration>?
  >?
  ssmParameterConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiDistributionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionConfigurationDistributionAmiDistributionConfiguration,
            Map<String, dynamic>
          >(amiDistributionConfiguration, (value) => value.toMap()),
      'containerDistributionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionConfigurationDistributionContainerDistributionConfiguration,
            Map<String, dynamic>
          >(containerDistributionConfiguration, (value) => value.toMap()),
      'fastLaunchConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionConfigurationDistributionFastLaunchConfiguration>,
            List<Map<String, dynamic>>
          >(
            fastLaunchConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionConfigurationDistributionFastLaunchConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchTemplateConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DistributionConfigurationDistributionLaunchTemplateConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            launchTemplateConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionConfigurationDistributionLaunchTemplateConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'licenseConfigurationArns': ?licenseConfigurationArns,
      'region': region,
      's3ExportConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionConfigurationDistributionS3ExportConfiguration,
            Map<String, dynamic>
          >(s3ExportConfiguration, (value) => value.toMap()),
      'ssmParameterConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DistributionConfigurationDistributionSsmParameterConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            ssmParameterConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionConfigurationDistributionSsmParameterConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiDistributionConfiguration: pulumi.decodeOptionalObjectInput(
        map['amiDistributionConfiguration'],
        DistributionConfigurationDistributionAmiDistributionConfiguration
            .fromMap,
      ),
      containerDistributionConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerDistributionConfiguration'],
        DistributionConfigurationDistributionContainerDistributionConfiguration
            .fromMap,
      ),
      fastLaunchConfigurations: pulumi.decodeOptionalInput(
        map['fastLaunchConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionConfigurationDistributionFastLaunchConfiguration.fromMap,
        ),
      ),
      launchTemplateConfigurations: pulumi.decodeOptionalInput(
        map['launchTemplateConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionConfigurationDistributionLaunchTemplateConfiguration
              .fromMap,
        ),
      ),
      licenseConfigurationArns: pulumi.decodeOptionalInput(
        map['licenseConfigurationArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      s3ExportConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3ExportConfiguration'],
        DistributionConfigurationDistributionS3ExportConfiguration.fromMap,
      ),
      ssmParameterConfigurations: pulumi.decodeOptionalInput(
        map['ssmParameterConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionConfigurationDistributionSsmParameterConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
