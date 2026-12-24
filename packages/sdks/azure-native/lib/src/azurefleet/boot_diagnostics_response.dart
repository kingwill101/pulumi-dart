// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Boot Diagnostics is a debugging feature which allows you to view Console Output
/// and Screenshot to diagnose VM status. You can easily view the output of your
/// console log. Azure also enables you to see a screenshot of the VM from the
/// hypervisor.
class const BootDiagnosticsResponse({
  /// Whether boot diagnostics should be enabled on the Virtual Machine.
  final pulumi.Input<bool?>? enabled,

  /// Uri of the storage account to use for placing the console output and
  /// screenshot. If storageUri is not specified while enabling boot diagnostics,
  /// managed storage will be used.
  final pulumi.Input<String?>? storageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'storageUri': ?storageUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      storageUri: pulumi.decodeOptionalInput(
        map['storageUri'],
        pulumi.decodeString,
      ),
    );
  }
}
