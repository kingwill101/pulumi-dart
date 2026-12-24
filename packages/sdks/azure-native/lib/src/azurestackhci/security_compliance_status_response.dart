// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Security compliance properties of the resource
class const SecurityComplianceStatusResponse({
  /// Indicates whether data at-rest encryption is enabled on Azure Stack HCI clustered volumes.
  required final pulumi.Input<String> dataAtRestEncrypted,

  /// Indicates whether HCI cluster has data in-transit protection.
  required final pulumi.Input<String> dataInTransitProtected,

  /// Time in UTC when compliance status was last updated.
  required final pulumi.Input<String> lastUpdated,

  /// Indicates whether HCI hosts meets secured-core server requirements.
  required final pulumi.Input<String> securedCoreCompliance,

  /// Indicates whether HCI hosts have enforced consistent Windows Defender Application Control.
  required final pulumi.Input<String> wdacCompliance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAtRestEncrypted': dataAtRestEncrypted,
      'dataInTransitProtected': dataInTransitProtected,
      'lastUpdated': lastUpdated,
      'securedCoreCompliance': securedCoreCompliance,
      'wdacCompliance': wdacCompliance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAtRestEncrypted: pulumi.decodeInput(
        map['dataAtRestEncrypted'],
        pulumi.decodeString,
      ),
      dataInTransitProtected: pulumi.decodeInput(
        map['dataInTransitProtected'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      securedCoreCompliance: pulumi.decodeInput(
        map['securedCoreCompliance'],
        pulumi.decodeString,
      ),
      wdacCompliance: pulumi.decodeInput(
        map['wdacCompliance'],
        pulumi.decodeString,
      ),
    );
  }
}
