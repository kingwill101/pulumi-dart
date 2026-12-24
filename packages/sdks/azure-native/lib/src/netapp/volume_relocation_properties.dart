// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume relocation properties
class const VolumeRelocationProperties({
  /// Has relocation been requested for this volume
  final pulumi.Input<bool?>? relocationRequested,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'relocationRequested': ?relocationRequested};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relocationRequested: pulumi.decodeOptionalInput(
        map['relocationRequested'],
        pulumi.decodeBool,
      ),
    );
  }
}
