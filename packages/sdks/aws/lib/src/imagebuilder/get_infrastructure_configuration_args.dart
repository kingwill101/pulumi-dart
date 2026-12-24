// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_imagebuilder_get_infrastructure_configuration_get_infrastructure_configuration_args_doc}
/// Arguments for getInfrastructureConfiguration.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_get_infrastructure_configuration_get_infrastructure_configuration_args_doc}
class const GetInfrastructureConfigurationArgs({
  /// ARN of the infrastructure configuration.
  required final pulumi.Input<String> arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the infrastructure created by the infrastructure configuration.
  final pulumi.Input<Map<String, String>?>? resourceTags,

  /// Key-value map of resource tags for the infrastructure configuration.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'region': ?region,
      'resourceTags': ?resourceTags,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
