// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_configuration_distribution.dart';

/// {@template pulumi_imagebuilder_distribution_configuration_distribution_configuration_args_doc}
/// The set of arguments for DistributionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_distribution_configuration_distribution_configuration_args_doc}
class const DistributionConfigurationArgs({
  /// Description of the distribution configuration.
  final pulumi.Input<String?>? description,

  /// One or more configuration blocks with distribution settings. Detailed below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<DistributionConfigurationDistribution>>
  distributions,

  /// Name of the distribution configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the distribution configuration. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'distributions':
          pulumi.Input.mapInputValue<
            List<DistributionConfigurationDistribution>,
            List<Map<String, dynamic>>
          >(
            distributions,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionConfigurationDistribution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      distributions: pulumi.decodeInput(
        map['distributions'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionConfigurationDistribution.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
