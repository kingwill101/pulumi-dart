// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multiplex_program_multiplex_program_settings.dart';
import 'multiplex_program_timeouts.dart';

/// Input properties used for looking up and filtering MultiplexProgram resources.
class const MultiplexProgramState({
  /// Multiplex ID.
  final pulumi.Input<String?>? multiplexId,

  /// MultiplexProgram settings. See `multiplexProgramSettings` Block for more details.
  final pulumi.Input<MultiplexProgramMultiplexProgramSettings?>?
  multiplexProgramSettings,

  /// Unique program name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? programName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<MultiplexProgramTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiplexId': ?multiplexId,
      'multiplexProgramSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexProgramMultiplexProgramSettings,
            Map<String, dynamic>
          >(multiplexProgramSettings, (value) => value.toMap()),
      'programName': ?programName,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexProgramTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiplexId: pulumi.decodeOptionalInput(
        map['multiplexId'],
        pulumi.decodeString,
      ),
      multiplexProgramSettings: pulumi.decodeOptionalObjectInput(
        map['multiplexProgramSettings'],
        MultiplexProgramMultiplexProgramSettings.fromMap,
      ),
      programName: pulumi.decodeOptionalInput(
        map['programName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MultiplexProgramTimeouts.fromMap,
      ),
    );
  }
}
