// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_linux_parameters_response.dart';
import 'input_windows_parameters_response.dart';

/// Input configuration for a patch run
class InputPatchConfigurationResponse {
  /// Input parameters specific to patching Linux machine. For Windows machines, do not pass this property.
  final pulumi.Input<InputLinuxParametersResponse?>? linuxParameters;

  /// Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed.
  final pulumi.Input<String?>? rebootSetting;

  /// Input parameters specific to patching a Windows machine. For Linux machines, do not pass this property.
  final pulumi.Input<InputWindowsParametersResponse?>? windowsParameters;

  /// Creates a new [InputPatchConfigurationResponse].
  /// [linuxParameters] Input parameters specific to patching Linux machine. For Windows machines, do not pass this property.
  /// [rebootSetting] Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed.
  /// [windowsParameters] Input parameters specific to patching a Windows machine. For Linux machines, do not pass this property.
  new({
    this.linuxParameters,
    pulumi.Input<String?>? rebootSetting,
    this.windowsParameters,
  }) : rebootSetting = rebootSetting ?? pulumi.Input.fromValue('IfRequired');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxParameters':
          ?pulumi.Input.mapOptionalInputValue<
            InputLinuxParametersResponse,
            Map<String, dynamic>
          >(linuxParameters, (value) => value.toMap()),
      'rebootSetting': ?rebootSetting,
      'windowsParameters':
          ?pulumi.Input.mapOptionalInputValue<
            InputWindowsParametersResponse,
            Map<String, dynamic>
          >(windowsParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxParameters: pulumi.decodeOptionalObjectInput(
        map['linuxParameters'],
        InputLinuxParametersResponse.fromMap,
      ),
      rebootSetting: pulumi.decodeOptionalInput(
        map['rebootSetting'],
        pulumi.decodeString,
      ),
      windowsParameters: pulumi.decodeOptionalObjectInput(
        map['windowsParameters'],
        InputWindowsParametersResponse.fromMap,
      ),
    );
  }
}
