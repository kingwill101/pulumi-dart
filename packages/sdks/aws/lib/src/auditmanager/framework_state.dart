// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_control_set.dart';

/// Input properties used for looking up and filtering Framework resources.
class const FrameworkState({
  /// ARN of the framework.
  /// * `control_sets[*].id` - Unique identifier for the framework control set.
  final pulumi.Input<String?>? arn,

  /// Compliance type that the new custom framework supports, such as `CIS` or `HIPAA`.
  final pulumi.Input<String?>? complianceType,

  /// Configuration block(s) for the control sets that are associated with the framework. See `controlSets` Block below for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<FrameworkControlSet>?>? controlSets,

  /// Description of the framework.
  final pulumi.Input<String?>? description,

  /// Framework type, such as a custom framework or a standard framework.
  final pulumi.Input<String?>? frameworkType,

  /// Name of the framework.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the framework. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'complianceType': ?complianceType,
      'controlSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrameworkControlSet>,
            List<Map<String, dynamic>>
          >(
            controlSets,
            (value) =>
                pulumi.Input.encodeList<
                  FrameworkControlSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'frameworkType': ?frameworkType,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      complianceType: pulumi.decodeOptionalInput(
        map['complianceType'],
        pulumi.decodeString,
      ),
      controlSets: pulumi.decodeOptionalInput(
        map['controlSets'],
        (value) => pulumi.decodeObjectList(value, FrameworkControlSet.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      frameworkType: pulumi.decodeOptionalInput(
        map['frameworkType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
