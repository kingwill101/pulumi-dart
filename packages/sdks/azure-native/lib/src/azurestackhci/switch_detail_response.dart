// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'switch_extension_response.dart';

/// List of switch details for edge device.
class const SwitchDetailResponse({
  /// This represents extensions installed on virtualSwitch.
  required final pulumi.Input<List<SwitchExtensionResponse>> extensions,

  /// The name of the switch.
  required final pulumi.Input<String> switchName,

  /// The type of the switch. e.g. external, internal.
  required final pulumi.Input<String> switchType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensions':
          pulumi.Input.mapInputValue<
            List<SwitchExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  SwitchExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'switchName': switchName,
      'switchType': switchType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensions: pulumi.decodeInput(
        map['extensions'],
        (value) =>
            pulumi.decodeObjectList(value, SwitchExtensionResponse.fromMap),
      ),
      switchName: pulumi.decodeInput(map['switchName'], pulumi.decodeString),
      switchType: pulumi.decodeInput(map['switchType'], pulumi.decodeString),
    );
  }
}
