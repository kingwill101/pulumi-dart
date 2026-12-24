// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcIpamScope resources.
class const VpcIpamScopeState({
  /// ARN of the scope.
  final pulumi.Input<String?>? arn,

  /// Description for the scope you're creating.
  final pulumi.Input<String?>? description,

  /// ARN of the IPAM for which you're creating this scope.
  final pulumi.Input<String?>? ipamArn,

  /// ID of the IPAM for which you're creating this scope.
  final pulumi.Input<String?>? ipamId,

  /// Type of the scope.
  final pulumi.Input<String?>? ipamScopeType,

  /// Whether the scope is the default scope.
  final pulumi.Input<bool?>? isDefault,

  /// Number of pools in the scope.
  final pulumi.Input<int?>? poolCount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'ipamArn': ?ipamArn,
      'ipamId': ?ipamId,
      'ipamScopeType': ?ipamScopeType,
      'isDefault': ?isDefault,
      'poolCount': ?poolCount,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipamArn: pulumi.decodeOptionalInput(map['ipamArn'], pulumi.decodeString),
      ipamId: pulumi.decodeOptionalInput(map['ipamId'], pulumi.decodeString),
      ipamScopeType: pulumi.decodeOptionalInput(
        map['ipamScopeType'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      poolCount: pulumi.decodeOptionalInput(map['poolCount'], pulumi.decodeInt),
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
