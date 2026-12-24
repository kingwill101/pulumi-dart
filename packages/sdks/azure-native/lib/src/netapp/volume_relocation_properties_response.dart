// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume relocation properties
class const VolumeRelocationPropertiesResponse({
  /// Has relocation finished and is ready to be cleaned up
  required final pulumi.Input<bool> readyToBeFinalized,

  /// Has relocation been requested for this volume
  final pulumi.Input<bool?>? relocationRequested,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readyToBeFinalized': readyToBeFinalized,
      'relocationRequested': ?relocationRequested,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readyToBeFinalized: pulumi.decodeInput(
        map['readyToBeFinalized'],
        pulumi.decodeBool,
      ),
      relocationRequested: pulumi.decodeOptionalInput(
        map['relocationRequested'],
        pulumi.decodeBool,
      ),
    );
  }
}
