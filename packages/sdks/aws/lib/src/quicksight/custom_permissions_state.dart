// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_permissions_capabilities.dart';

/// Input properties used for looking up and filtering CustomPermissions resources.
class const CustomPermissionsState({
  /// ARN of the custom permissions profile.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Actions to include in the custom permissions profile. See `capabilities` Block.
  final pulumi.Input<CustomPermissionsCapabilities?>? capabilities,

  /// Custom permissions profile name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? customPermissionsName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            CustomPermissionsCapabilities,
            Map<String, dynamic>
          >(capabilities, (value) => value.toMap()),
      'customPermissionsName': ?customPermissionsName,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      capabilities: pulumi.decodeOptionalObjectInput(
        map['capabilities'],
        CustomPermissionsCapabilities.fromMap,
      ),
      customPermissionsName: pulumi.decodeOptionalInput(
        map['customPermissionsName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
