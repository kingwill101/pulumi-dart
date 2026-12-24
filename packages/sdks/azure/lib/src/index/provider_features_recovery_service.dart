// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesRecoveryService({
  final pulumi.Input<bool?>? purgeProtectedItemsFromVaultOnDestroy,
  final pulumi.Input<bool?>? vmBackupStopProtectionAndRetainDataOnDestroy,
  final pulumi.Input<bool?>? vmBackupSuspendProtectionAndRetainDataOnDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'purgeProtectedItemsFromVaultOnDestroy':
          ?purgeProtectedItemsFromVaultOnDestroy,
      'vmBackupStopProtectionAndRetainDataOnDestroy':
          ?vmBackupStopProtectionAndRetainDataOnDestroy,
      'vmBackupSuspendProtectionAndRetainDataOnDestroy':
          ?vmBackupSuspendProtectionAndRetainDataOnDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      purgeProtectedItemsFromVaultOnDestroy: pulumi.decodeOptionalInput(
        map['purgeProtectedItemsFromVaultOnDestroy'],
        pulumi.decodeBool,
      ),
      vmBackupStopProtectionAndRetainDataOnDestroy: pulumi.decodeOptionalInput(
        map['vmBackupStopProtectionAndRetainDataOnDestroy'],
        pulumi.decodeBool,
      ),
      vmBackupSuspendProtectionAndRetainDataOnDestroy: pulumi
          .decodeOptionalInput(
            map['vmBackupSuspendProtectionAndRetainDataOnDestroy'],
            pulumi.decodeBool,
          ),
    );
  }
}
