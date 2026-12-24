// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_scanning_configuration_rule_repository_filter.dart';

class const RegistryScanningConfigurationRule({
  /// One or more repository filter blocks, containing a `filter` (required string filtering repositories, see pattern regex [here](https://docs.aws.amazon.com/AmazonECR/latest/APIReference/API_ScanningRepositoryFilter.html)) and a `filterType` (required string, currently only `WILDCARD` is supported).
  required final pulumi.Input<
    List<RegistryScanningConfigurationRuleRepositoryFilter>
  >
  repositoryFilters,

  /// The frequency that scans are performed at for a private registry. Can be `SCAN_ON_PUSH`, `CONTINUOUS_SCAN`, or `MANUAL`.
  required final pulumi.Input<String> scanFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryFilters':
          pulumi.Input.mapInputValue<
            List<RegistryScanningConfigurationRuleRepositoryFilter>,
            List<Map<String, dynamic>>
          >(
            repositoryFilters,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryScanningConfigurationRuleRepositoryFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scanFrequency': scanFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryFilters: pulumi.decodeInput(
        map['repositoryFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryScanningConfigurationRuleRepositoryFilter.fromMap,
        ),
      ),
      scanFrequency: pulumi.decodeInput(
        map['scanFrequency'],
        pulumi.decodeString,
      ),
    );
  }
}
