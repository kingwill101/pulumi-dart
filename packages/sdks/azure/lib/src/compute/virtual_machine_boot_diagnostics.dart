// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineBootDiagnostics({
  /// Should Boot Diagnostics be enabled for this Virtual Machine?
  required final pulumi.Input<bool> enabled,

  /// The Storage Account's Blob Endpoint which should hold the virtual machine's diagnostic files.
  ///
  /// &gt; **NOTE:** This needs to be the root of a Storage Account and not a Storage Container.
  required final pulumi.Input<String> storageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'storageUri': storageUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      storageUri: pulumi.decodeInput(map['storageUri'], pulumi.decodeString),
    );
  }
}
