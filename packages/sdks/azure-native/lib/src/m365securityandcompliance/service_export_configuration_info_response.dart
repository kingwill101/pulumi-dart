// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Export operation configuration information
class const ServiceExportConfigurationInfoResponse({
  /// The name of the default export storage account.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageAccountName': ?storageAccountName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
