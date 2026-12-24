// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_event_config.dart';

/// {@template pulumi_appsync_api_api_args_doc}
/// The set of arguments for Api.
/// {@endtemplate}
/// {@macro pulumi_appsync_api_api_args_doc}
class const ApiArgs({
  /// Configuration for the Event API. See `eventConfig` Block below.
  required final pulumi.Input<ApiEventConfig> eventConfig,

  /// Name of the Event API.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Contact information for the owner of the Event API.
  final pulumi.Input<String?>? ownerContact,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventConfig':
          pulumi.Input.mapInputValue<ApiEventConfig, Map<String, dynamic>>(
            eventConfig,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'ownerContact': ?ownerContact,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventConfig: pulumi.decodeObjectInput(
        map['eventConfig'],
        ApiEventConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerContact: pulumi.decodeOptionalInput(
        map['ownerContact'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
