// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the last successful slot swap operation.
class const SlotSwapStatusResponse({
  /// The destination slot of the last swap operation.
  required final pulumi.Input<String> destinationSlotName,

  /// The source slot of the last swap operation.
  required final pulumi.Input<String> sourceSlotName,

  /// The time the last successful slot swap completed.
  required final pulumi.Input<String> timestampUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationSlotName': destinationSlotName,
      'sourceSlotName': sourceSlotName,
      'timestampUtc': timestampUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationSlotName: pulumi.decodeInput(
        map['destinationSlotName'],
        pulumi.decodeString,
      ),
      sourceSlotName: pulumi.decodeInput(
        map['sourceSlotName'],
        pulumi.decodeString,
      ),
      timestampUtc: pulumi.decodeInput(
        map['timestampUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
