// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Guaranteed tier definition.
class const Guaranteed({
  /// Optional. Defines the minimum duration of the guarantee. If specified, the requested resources will only be provisioned if they can be allocated for at least the given duration.
  final pulumi.Input<String?>? minDuration,

  /// Optional. Specifies the request should be scheduled on reserved capacity.
  final pulumi.Input<bool?>? reserved,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minDuration': ?minDuration,
      'reserved': ?reserved,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minDuration: pulumi.decodeOptionalInput(
        map['minDuration'],
        pulumi.decodeString,
      ),
      reserved: pulumi.decodeOptionalInput(map['reserved'], pulumi.decodeBool),
    );
  }
}
