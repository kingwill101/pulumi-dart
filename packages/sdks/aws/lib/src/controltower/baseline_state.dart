// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'baseline_parameters.dart';
import 'baseline_timeouts.dart';

/// Input properties used for looking up and filtering Baseline resources.
class const BaselineState({
  /// ARN of the Baseline.
  final pulumi.Input<String?>? arn,

  /// The ARN of the baseline to be enabled.
  final pulumi.Input<String?>? baselineIdentifier,

  /// The version of the baseline to be enabled.
  final pulumi.Input<String?>? baselineVersion,
  final pulumi.Input<String?>? operationIdentifier,

  /// A list of key-value objects that specify enablement parameters, where key is a string and value is a document of any type. See Parameter below for details.
  final pulumi.Input<BaselineParameters?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the landing zone. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the landing zone, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The ARN of the target on which the baseline will be enabled. Only OUs are supported as targets.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? targetIdentifier,
  final pulumi.Input<BaselineTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'baselineIdentifier': ?baselineIdentifier,
      'baselineVersion': ?baselineVersion,
      'operationIdentifier': ?operationIdentifier,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            BaselineParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetIdentifier': ?targetIdentifier,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            BaselineTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      baselineIdentifier: pulumi.decodeOptionalInput(
        map['baselineIdentifier'],
        pulumi.decodeString,
      ),
      baselineVersion: pulumi.decodeOptionalInput(
        map['baselineVersion'],
        pulumi.decodeString,
      ),
      operationIdentifier: pulumi.decodeOptionalInput(
        map['operationIdentifier'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        BaselineParameters.fromMap,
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
      targetIdentifier: pulumi.decodeOptionalInput(
        map['targetIdentifier'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        BaselineTimeouts.fromMap,
      ),
    );
  }
}
