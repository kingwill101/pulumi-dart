// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RecoveryGroup resources.
class const RecoveryGroupState({
  /// ARN of the recovery group
  final pulumi.Input<String?>? arn,

  /// List of cell arns to add as nested fault domains within this recovery group
  final pulumi.Input<List<String>?>? cells,

  /// A unique name describing the recovery group.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? recoveryGroupName,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cells': ?cells,
      'recoveryGroupName': ?recoveryGroupName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recoveryGroupName: pulumi.decodeOptionalInput(
        map['recoveryGroupName'],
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
