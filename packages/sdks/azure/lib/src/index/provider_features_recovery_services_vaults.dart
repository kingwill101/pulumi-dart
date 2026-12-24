// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesRecoveryServicesVaults({
  final pulumi.Input<bool?>? recoverSoftDeletedBackupProtectedVm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recoverSoftDeletedBackupProtectedVm':
          ?recoverSoftDeletedBackupProtectedVm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recoverSoftDeletedBackupProtectedVm: pulumi.decodeOptionalInput(
        map['recoverSoftDeletedBackupProtectedVm'],
        pulumi.decodeBool,
      ),
    );
  }
}
