// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_configuration_distribution_container_distribution_configuration_target_repository.dart';

class const GetDistributionConfigurationDistributionContainerDistributionConfiguration({
  /// Set of tags that are attached to the container distribution configuration.
  required final pulumi.Input<List<String>> containerTags,

  /// Description of the container distribution configuration.
  required final pulumi.Input<String> description,

  /// Set of destination repositories for the container distribution configuration.
  required final pulumi.Input<
    List<
      GetDistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository
    >
  >
  targetRepositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerTags': containerTags,
      'description': description,
      'targetRepositories':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository
            >,
            List<Map<String, dynamic>>
          >(
            targetRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerTags: pulumi.decodeInput(
        map['containerTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      targetRepositories: pulumi.decodeInput(
        map['targetRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository
              .fromMap,
        ),
      ),
    );
  }
}
