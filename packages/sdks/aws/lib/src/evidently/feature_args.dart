// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_variation.dart';

/// {@template pulumi_evidently_feature_feature_args_doc}
/// The set of arguments for Feature.
/// {@endtemplate}
/// {@macro pulumi_evidently_feature_feature_args_doc}
class const FeatureArgs({
  /// The name of the variation to use as the default variation. The default variation is served to users who are not allocated to any ongoing launches or experiments of this feature. This variation must also be listed in the `variations` structure. If you omit `defaultVariation`, the first variation listed in the `variations` structure is used as the default variation.
  final pulumi.Input<String?>? defaultVariation,

  /// Specifies the description of the feature.
  final pulumi.Input<String?>? description,

  /// Specify users that should always be served a specific variation of a feature. Each user is specified by a key-value pair . For each key, specify a user by entering their user ID, account ID, or some other identifier. For the value, specify the name of the variation that they are to be served.
  final pulumi.Input<Map<String, String>?>? entityOverrides,

  /// Specify `ALL_RULES` to activate the traffic allocation specified by any ongoing launches or experiments. Specify `DEFAULT_VARIATION` to serve the default variation to all users instead.
  final pulumi.Input<String?>? evaluationStrategy,

  /// The name for the new feature. Minimum length of `1`. Maximum length of `127`.
  final pulumi.Input<String?>? name,

  /// The name or ARN of the project that is to contain the new feature.
  required final pulumi.Input<String> project,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the feature. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// One or more blocks that contain the configuration of the feature's different variations. Detailed below
  required final pulumi.Input<List<FeatureVariation>> variations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultVariation': ?defaultVariation,
      'description': ?description,
      'entityOverrides': ?entityOverrides,
      'evaluationStrategy': ?evaluationStrategy,
      'name': ?name,
      'project': project,
      'region': ?region,
      'tags': ?tags,
      'variations':
          pulumi.Input.mapInputValue<
            List<FeatureVariation>,
            List<Map<String, dynamic>>
          >(
            variations,
            (value) =>
                pulumi.Input.encodeList<FeatureVariation, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultVariation: pulumi.decodeOptionalInput(
        map['defaultVariation'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      entityOverrides: pulumi.decodeOptionalInput(
        map['entityOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      evaluationStrategy: pulumi.decodeOptionalInput(
        map['evaluationStrategy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      variations: pulumi.decodeInput(
        map['variations'],
        (value) => pulumi.decodeObjectList(value, FeatureVariation.fromMap),
      ),
    );
  }
}
