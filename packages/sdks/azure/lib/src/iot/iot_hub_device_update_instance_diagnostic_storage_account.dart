// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IotHubDeviceUpdateInstanceDiagnosticStorageAccount({
  /// Connection String of the Diagnostic Storage Account.
  required final pulumi.Input<String> connectionString,

  /// Resource ID of the Diagnostic Storage Account.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectionString': connectionString, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
