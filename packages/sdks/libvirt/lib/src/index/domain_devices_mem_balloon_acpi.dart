// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesMemBalloonAcpi({
  /// Sets the index for the ACPI device associated with pstore, which is used for handling multiple ACPI elements.
  final pulumi.Input<double?>? index,
  final pulumi.Input<String?>? nodeset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'index': ?index, 'nodeset': ?nodeset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeNumber),
      nodeset: pulumi.decodeOptionalInput(map['nodeset'], pulumi.decodeString),
    );
  }
}
