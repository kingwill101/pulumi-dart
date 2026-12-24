// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudAppCustomPersistentDisk({
  /// These are the mount options for a persistent disk.
  final pulumi.Input<List<String>?>? mountOptions,

  /// The mount path of the persistent disk.
  required final pulumi.Input<String> mountPath,

  /// Indicates whether the persistent disk is a readOnly one.
  final pulumi.Input<bool?>? readOnlyEnabled,

  /// The share name of the Azure File share.
  required final pulumi.Input<String> shareName,

  /// The name of the Spring Cloud Storage.
  required final pulumi.Input<String> storageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions': ?mountOptions,
      'mountPath': mountPath,
      'readOnlyEnabled': ?readOnlyEnabled,
      'shareName': shareName,
      'storageName': storageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      readOnlyEnabled: pulumi.decodeOptionalInput(
        map['readOnlyEnabled'],
        pulumi.decodeBool,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      storageName: pulumi.decodeInput(map['storageName'], pulumi.decodeString),
    );
  }
}
