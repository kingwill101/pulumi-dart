// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_configuration_distribution_container_distribution_configuration_target_repository.dart';

class const DistributionConfigurationDistributionContainerDistributionConfiguration({
  /// Set of tags that are attached to the container distribution configuration.
  final pulumi.Input<List<String>?>? containerTags,

  /// Description of the container distribution configuration.
  final pulumi.Input<String?>? description,

  /// Configuration block with the destination repository for the container distribution configuration.
  required final pulumi.Input<
    DistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository
  >
  targetRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerTags': ?containerTags,
      'description': ?description,
      'targetRepository':
          pulumi.Input.mapInputValue<
            DistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository,
            Map<String, dynamic>
          >(targetRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerTags: pulumi.decodeOptionalInput(
        map['containerTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      targetRepository: pulumi.decodeObjectInput(
        map['targetRepository'],
        DistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository
            .fromMap,
      ),
    );
  }
}
