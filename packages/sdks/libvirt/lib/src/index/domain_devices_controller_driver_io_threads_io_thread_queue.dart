// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesControllerDriverIoThreadsIoThreadQueue({
  /// Assigns a unique identifier to the queue associated with the specific I/O thread of the controller driver.
  required final pulumi.Input<double> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeNumber));
  }
}
