// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_service_private_registry_access.dart';
import 'container_service_public_domain_names.dart';

/// Input properties used for looking up and filtering ContainerService resources.
class const ContainerServiceState({
  /// ARN of the container service.
  final pulumi.Input<String?>? arn,

  /// Availability Zone. Follows the format us-east-2a (case-sensitive).
  final pulumi.Input<String?>? availabilityZone,

  /// Date and time when the container service was created.
  final pulumi.Input<String?>? createdAt,

  /// Whether to disable the container service. Defaults to `false`.
  final pulumi.Input<bool?>? isDisabled,

  /// Name of the container service. Names must be of length 1 to 63, and be unique within each AWS Region in your Lightsail account.
  final pulumi.Input<String?>? name,

  /// Power specification for the container service. The power specifies the amount of memory, the number of vCPUs, and the monthly price of each node of the container service. Possible values: `nano`, `micro`, `small`, `medium`, `large`, `xlarge`.
  final pulumi.Input<String?>? power,

  /// Power ID of the container service.
  final pulumi.Input<String?>? powerId,

  /// Principal ARN of the container service. The principal ARN can be used to create a trust relationship between your standard AWS account and your Lightsail container service.
  final pulumi.Input<String?>? principalArn,

  /// Private domain name of the container service. The private domain name is accessible only by other resources within the default VPC of your Lightsail account.
  final pulumi.Input<String?>? privateDomainName,

  /// Configuration for the container service to access private container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) private repositories. See below.
  final pulumi.Input<ContainerServicePrivateRegistryAccess?>?
  privateRegistryAccess,

  /// Public domain names to use with the container service, such as example.com and www.example.com. You can specify up to four public domain names for a container service. The domain names that you specify are used when you create a deployment with a container configured as the public endpoint of your container service. If you don't specify public domain names, then you can use the default domain of the container service. See below.
  final pulumi.Input<ContainerServicePublicDomainNames?>? publicDomainNames,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Lightsail resource type of the container service (i.e., ContainerService).
  final pulumi.Input<String?>? resourceType,

  /// Scale specification for the container service. The scale specifies the allocated compute nodes of the container service.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? scale,

  /// Current state of the container service.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. To create a key-only tag, use an empty string as the value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Publicly accessible URL of the container service. If no public endpoint is specified in the currentDeployment, this URL returns a 404 response.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'createdAt': ?createdAt,
      'isDisabled': ?isDisabled,
      'name': ?name,
      'power': ?power,
      'powerId': ?powerId,
      'principalArn': ?principalArn,
      'privateDomainName': ?privateDomainName,
      'privateRegistryAccess':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerServicePrivateRegistryAccess,
            Map<String, dynamic>
          >(privateRegistryAccess, (value) => value.toMap()),
      'publicDomainNames':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerServicePublicDomainNames,
            Map<String, dynamic>
          >(publicDomainNames, (value) => value.toMap()),
      'region': ?region,
      'resourceType': ?resourceType,
      'scale': ?scale,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      isDisabled: pulumi.decodeOptionalInput(
        map['isDisabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      power: pulumi.decodeOptionalInput(map['power'], pulumi.decodeString),
      powerId: pulumi.decodeOptionalInput(map['powerId'], pulumi.decodeString),
      principalArn: pulumi.decodeOptionalInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
      privateDomainName: pulumi.decodeOptionalInput(
        map['privateDomainName'],
        pulumi.decodeString,
      ),
      privateRegistryAccess: pulumi.decodeOptionalObjectInput(
        map['privateRegistryAccess'],
        ContainerServicePrivateRegistryAccess.fromMap,
      ),
      publicDomainNames: pulumi.decodeOptionalObjectInput(
        map['publicDomainNames'],
        ContainerServicePublicDomainNames.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      scale: pulumi.decodeOptionalInput(map['scale'], pulumi.decodeInt),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
