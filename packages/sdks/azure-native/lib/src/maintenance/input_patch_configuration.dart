// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_linux_parameters.dart';
import 'input_windows_parameters.dart';

/// Input configuration for a patch run
class InputPatchConfiguration {
  /// Input parameters specific to patching Linux machine. For Windows machines, do not pass this property.
  final pulumi.Input<InputLinuxParameters?>? linuxParameters;

  /// Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed.
  final pulumi.Input<dynamic>? rebootSetting;

  /// Input parameters specific to patching a Windows machine. For Linux machines, do not pass this property.
  final pulumi.Input<InputWindowsParameters?>? windowsParameters;

  /// Creates a new [InputPatchConfiguration].
  /// [linuxParameters] Input parameters specific to patching Linux machine. For Windows machines, do not pass this property.
  /// [rebootSetting] Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed.
  /// [windowsParameters] Input parameters specific to patching a Windows machine. For Linux machines, do not pass this property.
  new({
    this.linuxParameters,
    pulumi.Input<dynamic>? rebootSetting,
    this.windowsParameters,
  }) : rebootSetting = rebootSetting ?? pulumi.Input.fromValue('IfRequired');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxParameters':
          ?pulumi.Input.mapOptionalInputValue<
            InputLinuxParameters,
            Map<String, dynamic>
          >(linuxParameters, (value) => value.toMap()),
      'rebootSetting': ?rebootSetting,
      'windowsParameters':
          ?pulumi.Input.mapOptionalInputValue<
            InputWindowsParameters,
            Map<String, dynamic>
          >(windowsParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxParameters: pulumi.decodeOptionalObjectInput(
        map['linuxParameters'],
        InputLinuxParameters.fromMap,
      ),
      rebootSetting: pulumi.decodeOptionalInput(
        map['rebootSetting'],
        (value) => value,
      ),
      windowsParameters: pulumi.decodeOptionalObjectInput(
        map['windowsParameters'],
        InputWindowsParameters.fromMap,
      ),
    );
  }
}
