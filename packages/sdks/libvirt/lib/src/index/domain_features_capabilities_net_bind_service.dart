// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesCapabilitiesNetBindService({
  /// Sets the state of the capability to wake from an alarm.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
