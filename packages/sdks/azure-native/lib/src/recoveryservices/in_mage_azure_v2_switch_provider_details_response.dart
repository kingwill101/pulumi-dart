// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageAzureV2 switch provider details.
class const InMageAzureV2SwitchProviderDetailsResponse({
  /// The target appliance Id.
  required final pulumi.Input<String> targetApplianceId,

  /// The target fabric Id.
  required final pulumi.Input<String> targetFabricId,

  /// The target resource Id.
  required final pulumi.Input<String> targetResourceId,

  /// The target vault Id.
  required final pulumi.Input<String> targetVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetApplianceId': targetApplianceId,
      'targetFabricId': targetFabricId,
      'targetResourceId': targetResourceId,
      'targetVaultId': targetVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetApplianceId: pulumi.decodeInput(
        map['targetApplianceId'],
        pulumi.decodeString,
      ),
      targetFabricId: pulumi.decodeInput(
        map['targetFabricId'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      targetVaultId: pulumi.decodeInput(
        map['targetVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
