// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_data_scanner_args_doc}
/// Arguments for getDataScanner.
/// {@endtemplate}
/// {@macro pulumi_security_get_data_scanner_args_doc}
class const GetDataScannerArgs({
  /// The name of the data scanner.
  required final pulumi.Input<String> scannerName,

  /// The scope of the data scanner. Valid scopes are a subscription (format: 'subscriptions/{subscriptionId}') or a resource group (format: 'subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}').
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scannerName': scannerName, 'scopeId': scopeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scannerName: pulumi.decodeInput(map['scannerName'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
