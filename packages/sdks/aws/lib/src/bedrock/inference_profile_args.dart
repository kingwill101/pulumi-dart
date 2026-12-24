// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_profile_model_source.dart';
import 'inference_profile_timeouts.dart';

/// {@template pulumi_bedrock_inference_profile_inference_profile_args_doc}
/// The set of arguments for InferenceProfile.
/// {@endtemplate}
/// {@macro pulumi_bedrock_inference_profile_inference_profile_args_doc}
class const InferenceProfileArgs({
  /// Description of the inference profile.
  final pulumi.Input<String?>? description,

  /// Source of the model this inference profile will track metrics and cost for. See `modelSource`.
  final pulumi.Input<InferenceProfileModelSource?>? modelSource,

  /// Name of the inference profile.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags for the inference profile.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<InferenceProfileTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'modelSource':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceProfileModelSource,
            Map<String, dynamic>
          >(modelSource, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      modelSource: pulumi.decodeOptionalObjectInput(
        map['modelSource'],
        InferenceProfileModelSource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InferenceProfileTimeouts.fromMap,
      ),
    );
  }
}
