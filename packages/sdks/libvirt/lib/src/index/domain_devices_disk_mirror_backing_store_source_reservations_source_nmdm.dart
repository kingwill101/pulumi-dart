// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceNmdm({
  /// Specifies the master device in a master-slave NMDM configuration for the EGD backend.
  required final pulumi.Input<String> master,

  /// Specifies the slave device in a master-slave NMDM configuration for the EGD backend.
  required final pulumi.Input<String> slave,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'master': master, 'slave': slave};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      master: pulumi.decodeInput(map['master'], pulumi.decodeString),
      slave: pulumi.decodeInput(map['slave'], pulumi.decodeString),
    );
  }
}
