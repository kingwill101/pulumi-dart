// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multiplex_program_multiplex_program_settings.dart';
import 'multiplex_program_timeouts.dart';

/// {@template pulumi_medialive_multiplex_program_multiplex_program_args_doc}
/// The set of arguments for MultiplexProgram.
/// {@endtemplate}
/// {@macro pulumi_medialive_multiplex_program_multiplex_program_args_doc}
class const MultiplexProgramArgs({
  /// Multiplex ID.
  required final pulumi.Input<String> multiplexId,

  /// MultiplexProgram settings. See `multiplexProgramSettings` Block for more details.
  final pulumi.Input<MultiplexProgramMultiplexProgramSettings?>?
  multiplexProgramSettings,

  /// Unique program name.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> programName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<MultiplexProgramTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiplexId': multiplexId,
      'multiplexProgramSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexProgramMultiplexProgramSettings,
            Map<String, dynamic>
          >(multiplexProgramSettings, (value) => value.toMap()),
      'programName': programName,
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
      multiplexId: pulumi.decodeInput(map['multiplexId'], pulumi.decodeString),
      multiplexProgramSettings: pulumi.decodeOptionalObjectInput(
        map['multiplexProgramSettings'],
        MultiplexProgramMultiplexProgramSettings.fromMap,
      ),
      programName: pulumi.decodeInput(map['programName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MultiplexProgramTimeouts.fromMap,
      ),
    );
  }
}
