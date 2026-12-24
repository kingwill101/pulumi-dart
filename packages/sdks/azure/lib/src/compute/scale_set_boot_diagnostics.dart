// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetBootDiagnostics({
  /// Whether to enable boot diagnostics for the virtual machine. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Blob endpoint for the storage account to hold the virtual machine's diagnostic files. This must be the root of a storage account, and not a storage container.
  required final pulumi.Input<String> storageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'storageUri': storageUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      storageUri: pulumi.decodeInput(map['storageUri'], pulumi.decodeString),
    );
  }
}
