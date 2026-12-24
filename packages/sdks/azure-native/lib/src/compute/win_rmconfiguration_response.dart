// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'win_rmlistener_response.dart';

/// Describes Windows Remote Management configuration of the VM
class const WinRMConfigurationResponse({
  /// The list of Windows Remote Management listeners
  final pulumi.Input<List<WinRMListenerResponse>?>? listeners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<WinRMListenerResponse>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  WinRMListenerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) =>
            pulumi.decodeObjectList(value, WinRMListenerResponse.fromMap),
      ),
    );
  }
}
