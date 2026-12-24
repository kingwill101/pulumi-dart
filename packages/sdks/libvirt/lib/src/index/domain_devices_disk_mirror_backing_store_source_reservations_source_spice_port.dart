// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceSpicePort({
  /// Sets the channel attribute for the SPICE port in the random number generator backend.
  required final pulumi.Input<String> channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'channel': channel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
    );
  }
}
