// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_profile_model.dart';
import 'inference_profile_model_source.dart';
import 'inference_profile_timeouts.dart';

/// Input properties used for looking up and filtering InferenceProfile resources.
class const InferenceProfileState({
  /// ARN of the inference profile.
  final pulumi.Input<String?>? arn,

  /// Time at which the inference profile was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the inference profile.
  final pulumi.Input<String?>? description,

  /// Source of the model this inference profile will track metrics and cost for. See `modelSource`.
  final pulumi.Input<InferenceProfileModelSource?>? modelSource,

  /// List of information about each model in the inference profile. See `models`.
  final pulumi.Input<List<InferenceProfileModel>?>? models,

  /// Name of the inference profile.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the inference profile. `ACTIVE` means that the inference profile is available to use.
  final pulumi.Input<String?>? status,

  /// Key-value mapping of resource tags for the inference profile.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<InferenceProfileTimeouts?>? timeouts,

  /// Type of the inference profile. `SYSTEM_DEFINED` means that the inference profile is defined by Amazon Bedrock. `APPLICATION` means that the inference profile is defined by the user.
  final pulumi.Input<String?>? type,

  /// Time at which the inference profile was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'description': ?description,
      'modelSource':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceProfileModelSource,
            Map<String, dynamic>
          >(modelSource, (value) => value.toMap()),
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<InferenceProfileModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  InferenceProfileModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      modelSource: pulumi.decodeOptionalObjectInput(
        map['modelSource'],
        InferenceProfileModelSource.fromMap,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, InferenceProfileModel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InferenceProfileTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
