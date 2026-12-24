// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_configuration.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// ARN of the deployment.
  final pulumi.Input<String?>? arn,

  /// Settings for the deployment. See `configuration` Block below.
  final pulumi.Input<DeploymentConfiguration?>? configuration,

  /// Description of the deployment.
  final pulumi.Input<String?>? description,

  /// Whether to publish the deployment. When `true`, the deployment is saved in the published (`ACTIVE`) state. When `false`, it is saved as a draft (`DRAFT`); for a published deployment, the draft is saved on top of the published version. Defaults to `true`.
  final pulumi.Input<bool?>? isPublished,

  /// Name of the deployment.
  final pulumi.Input<String?>? name,

  /// Set of ARNs of the policies to deploy. Specify 1 or 2 policies.
  final pulumi.Input<List<String>?>? policyArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the scope that selects the accounts and resources the policies apply to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? scopeArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **Note:** A policy or scope used by a deployment cannot be deleted. Configure `createBeforeDestroy` on referenced policy and scope resources so that a replacement is associated with the deployment before the old resource is deleted.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'description': ?description,
      'isPublished': ?isPublished,
      'name': ?name,
      'policyArns': ?policyArns,
      'region': ?region,
      'scopeArn': ?scopeArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        DeploymentConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isPublished: pulumi.decodeOptionalInput(
        map['isPublished'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyArns: pulumi.decodeOptionalInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scopeArn: pulumi.decodeOptionalInput(
        map['scopeArn'],
        pulumi.decodeString,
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
