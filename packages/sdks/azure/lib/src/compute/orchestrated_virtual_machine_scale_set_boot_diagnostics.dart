// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrchestratedVirtualMachineScaleSetBootDiagnostics({
  /// The Primary/Secondary Endpoint for the Azure Storage Account which should be used to store Boot Diagnostics, including Console Output and Screenshots from the Hypervisor. By including a `bootDiagnostics` block without passing the `storageAccountUri` field will cause the API to utilize a Managed Storage Account to store the Boot Diagnostics output.
  final pulumi.Input<String?>? storageAccountUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageAccountUri': ?storageAccountUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccountUri: pulumi.decodeOptionalInput(
        map['storageAccountUri'],
        pulumi.decodeString,
      ),
    );
  }
}
