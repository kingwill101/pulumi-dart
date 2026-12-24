// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multiplex_multiplex_settings.dart';

/// {@template pulumi_medialive_multiplex_multiplex_args_doc}
/// The set of arguments for Multiplex.
/// {@endtemplate}
/// {@macro pulumi_medialive_multiplex_multiplex_args_doc}
class const MultiplexArgs({
  /// List of availability zones. You must specify exactly two.
  required final pulumi.Input<List<String>> availabilityZones,

  /// Multiplex settings. See `multiplexSettings` Block for more details.
  final pulumi.Input<MultiplexMultiplexSettings?>? multiplexSettings,

  /// name of Multiplex.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to start the Multiplex. Defaults to `false`.
  final pulumi.Input<bool?>? startMultiplex,

  /// Map of tags to assign to the Multiplex. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': availabilityZones,
      'multiplexSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexMultiplexSettings,
            Map<String, dynamic>
          >(multiplexSettings, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'startMultiplex': ?startMultiplex,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multiplexSettings: pulumi.decodeOptionalObjectInput(
        map['multiplexSettings'],
        MultiplexMultiplexSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      startMultiplex: pulumi.decodeOptionalInput(
        map['startMultiplex'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
