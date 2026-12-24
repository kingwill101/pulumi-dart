// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDbus({
  /// Specifies the channel used for the DBus source in the EGD backend.
  final pulumi.Input<String?>? channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'channel': ?channel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeOptionalInput(map['channel'], pulumi.decodeString),
    );
  }
}
