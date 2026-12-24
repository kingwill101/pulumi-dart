// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesIommUseAcpi({
  /// Sets the ACPI ERST record index used by this pstore device; the value is a user-provided non-negative integer.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#pstore&gt;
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
