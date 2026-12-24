// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LicenseConfiguration resources.
class const LicenseConfigurationState({
  /// The license configuration ARN.
  final pulumi.Input<String?>? arn,

  /// Description of the license configuration.
  final pulumi.Input<String?>? description,

  /// Number of licenses managed by the license configuration.
  final pulumi.Input<int?>? licenseCount,

  /// Sets the number of available licenses as a hard limit.
  final pulumi.Input<bool?>? licenseCountHardLimit,

  /// Dimension to use to track license inventory. Specify either `vCPU`, `Instance`, `Core` or `Socket`.
  final pulumi.Input<String?>? licenseCountingType,

  /// Array of configured License Manager rules.
  final pulumi.Input<List<String>?>? licenseRules,

  /// Name of the license configuration.
  final pulumi.Input<String?>? name,

  /// Account ID of the owner of the license configuration.
  final pulumi.Input<String?>? ownerAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'licenseCount': ?licenseCount,
      'licenseCountHardLimit': ?licenseCountHardLimit,
      'licenseCountingType': ?licenseCountingType,
      'licenseRules': ?licenseRules,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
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
      licenseCount: pulumi.decodeOptionalInput(
        map['licenseCount'],
        pulumi.decodeInt,
      ),
      licenseCountHardLimit: pulumi.decodeOptionalInput(
        map['licenseCountHardLimit'],
        pulumi.decodeBool,
      ),
      licenseCountingType: pulumi.decodeOptionalInput(
        map['licenseCountingType'],
        pulumi.decodeString,
      ),
      licenseRules: pulumi.decodeOptionalInput(
        map['licenseRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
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
