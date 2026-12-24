// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'win_rmlistener.dart';

/// Describes Windows Remote Management configuration of the VM
class const WinRMConfiguration({
  /// The list of Windows Remote Management listeners
  final pulumi.Input<List<WinRMListener>?>? listeners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<WinRMListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<WinRMListener, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) => pulumi.decodeObjectList(value, WinRMListener.fromMap),
      ),
    );
  }
}
