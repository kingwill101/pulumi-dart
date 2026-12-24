// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesVirtualMachine({
  final pulumi.Input<bool?>? deleteOsDiskOnDeletion,
  final pulumi.Input<bool?>? detachImplicitDataDiskOnDeletion,
  final pulumi.Input<bool?>? gracefulShutdown,
  final pulumi.Input<bool?>? skipShutdownAndForceDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOsDiskOnDeletion': ?deleteOsDiskOnDeletion,
      'detachImplicitDataDiskOnDeletion': ?detachImplicitDataDiskOnDeletion,
      'gracefulShutdown': ?gracefulShutdown,
      'skipShutdownAndForceDelete': ?skipShutdownAndForceDelete,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOsDiskOnDeletion: pulumi.decodeOptionalInput(
        map['deleteOsDiskOnDeletion'],
        pulumi.decodeBool,
      ),
      detachImplicitDataDiskOnDeletion: pulumi.decodeOptionalInput(
        map['detachImplicitDataDiskOnDeletion'],
        pulumi.decodeBool,
      ),
      gracefulShutdown: pulumi.decodeOptionalInput(
        map['gracefulShutdown'],
        pulumi.decodeBool,
      ),
      skipShutdownAndForceDelete: pulumi.decodeOptionalInput(
        map['skipShutdownAndForceDelete'],
        pulumi.decodeBool,
      ),
    );
  }
}
