// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainOsAcpiTable({
  /// Defines the path to the ACPI table file that is loaded into the guest, specifying the resource location.
  required final pulumi.Input<String> path,

  /// Sets the type attribute for the ACPI table, defining its format and characteristics.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
