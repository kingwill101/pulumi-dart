// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual Enclave Default Settings
class EnclaveDefaultSettingsModelResponse {
  /// Diagnostic Destination.
  final pulumi.Input<String?>? diagnosticDestination;

  /// Key Vault Resource Id.
  final pulumi.Input<String> keyVaultResourceId;

  /// Log Analytics Resource Ids.
  final pulumi.Input<List<String>> logAnalyticsResourceIdCollection;

  /// Storage Account Resource Id.
  final pulumi.Input<String> storageAccountResourceId;

  /// Creates a new [EnclaveDefaultSettingsModelResponse].
  /// [diagnosticDestination] Diagnostic Destination.
  /// [keyVaultResourceId] Key Vault Resource Id.
  /// [logAnalyticsResourceIdCollection] Log Analytics Resource Ids.
  /// [storageAccountResourceId] Storage Account Resource Id.
  new({
    pulumi.Input<String?>? diagnosticDestination,
    required this.keyVaultResourceId,
    required this.logAnalyticsResourceIdCollection,
    required this.storageAccountResourceId,
  }) : diagnosticDestination =
           diagnosticDestination ?? pulumi.Input.fromValue('EnclaveOnly');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnosticDestination': ?diagnosticDestination,
      'keyVaultResourceId': keyVaultResourceId,
      'logAnalyticsResourceIdCollection': logAnalyticsResourceIdCollection,
      'storageAccountResourceId': storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticDestination: pulumi.decodeOptionalInput(
        map['diagnosticDestination'],
        pulumi.decodeString,
      ),
      keyVaultResourceId: pulumi.decodeInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      logAnalyticsResourceIdCollection: pulumi.decodeInput(
        map['logAnalyticsResourceIdCollection'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageAccountResourceId: pulumi.decodeInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
