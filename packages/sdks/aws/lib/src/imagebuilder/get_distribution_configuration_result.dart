// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_configuration_distribution.dart';

/// Result data returned by getDistributionConfiguration.
class const GetDistributionConfigurationResult({
  final String? arn,

  /// Date the distribution configuration was created.
  final String? dateCreated,

  /// Date the distribution configuration was updated.
  final String? dateUpdated,

  /// Description of the container distribution configuration.
  final String? description,

  /// Set of distributions.
  final List<GetDistributionConfigurationDistribution>? distributions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the distribution configuration.
  final String? name,

  /// AWS Region of distribution.
  final String? region,

  /// Key-value map of resource tags for the distribution configuration.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dateCreated': ?dateCreated,
      'dateUpdated': ?dateUpdated,
      'description': ?description,
      'distributions': ?switch (distributions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDistributionConfigurationDistribution,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dateCreated: pulumi.decodeOptional(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      dateUpdated: pulumi.decodeOptional(
        map['dateUpdated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distributions: pulumi.decodeOptional(
        map['distributions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistribution.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
