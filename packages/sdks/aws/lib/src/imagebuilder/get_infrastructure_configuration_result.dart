// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_infrastructure_configuration_instance_metadata_option.dart';
import 'get_infrastructure_configuration_logging.dart';
import 'get_infrastructure_configuration_placement.dart';

/// Result data returned by getInfrastructureConfiguration.
class const GetInfrastructureConfigurationResult({
  final String? arn,

  /// Date the infrastructure configuration was updated.
  final String? dateCreated,
  final String? dateUpdated,

  /// Description of the infrastructure configuration.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Nested list of instance metadata options for the HTTP requests that pipeline builds use to launch EC2 build and test instances.
  final List<GetInfrastructureConfigurationInstanceMetadataOption>?
  instanceMetadataOptions,

  /// Name of the IAM Instance Profile associated with the configuration.
  final String? instanceProfileName,

  /// Set of EC2 Instance Types associated with the configuration.
  final List<String>? instanceTypes,

  /// Name of the EC2 Key Pair associated with the configuration.
  final String? keyPair,

  /// Nested list of logging settings.
  final List<GetInfrastructureConfigurationLogging>? loggings,

  /// Name of the infrastructure configuration.
  final String? name,

  /// Placement settings that define where the instances that are launched from your image will run.
  final List<GetInfrastructureConfigurationPlacement>? placements,
  final String? region,

  /// Key-value map of resource tags for the infrastructure created by the infrastructure configuration.
  final Map<String, String>? resourceTags,

  /// Set of EC2 Security Group identifiers associated with the configuration.
  final List<String>? securityGroupIds,

  /// ARN of the SNS Topic associated with the configuration.
  final String? snsTopicArn,

  /// Identifier of the EC2 Subnet associated with the configuration.
  final String? subnetId,

  /// Key-value map of resource tags for the infrastructure configuration.
  final Map<String, String>? tags,

  /// Whether instances are terminated on failure.
  final bool? terminateInstanceOnFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dateCreated': ?dateCreated,
      'dateUpdated': ?dateUpdated,
      'description': ?description,
      'id': ?id,
      'instanceMetadataOptions': ?switch (instanceMetadataOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInfrastructureConfigurationInstanceMetadataOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceProfileName': ?instanceProfileName,
      'instanceTypes': ?instanceTypes,
      'keyPair': ?keyPair,
      'loggings': ?switch (loggings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInfrastructureConfigurationLogging,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'placements': ?switch (placements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInfrastructureConfigurationPlacement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'resourceTags': ?resourceTags,
      'securityGroupIds': ?securityGroupIds,
      'snsTopicArn': ?snsTopicArn,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'terminateInstanceOnFailure': ?terminateInstanceOnFailure,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceMetadataOptions: pulumi.decodeOptional(
        map['instanceMetadataOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInfrastructureConfigurationInstanceMetadataOption.fromMap,
        ),
      ),
      instanceProfileName: pulumi.decodeOptional(
        map['instanceProfileName'],
        pulumi.decodeString,
      ),
      instanceTypes: pulumi.decodeOptional(
        map['instanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyPair: pulumi.decodeOptional(map['keyPair'], pulumi.decodeString),
      loggings: pulumi.decodeOptional(
        map['loggings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInfrastructureConfigurationLogging.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      placements: pulumi.decodeOptional(
        map['placements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInfrastructureConfigurationPlacement.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceTags: pulumi.decodeOptional(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snsTopicArn: pulumi.decodeOptional(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminateInstanceOnFailure: pulumi.decodeOptional(
        map['terminateInstanceOnFailure'],
        pulumi.decodeBool,
      ),
    );
  }
}
