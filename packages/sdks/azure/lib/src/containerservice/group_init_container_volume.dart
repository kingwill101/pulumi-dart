// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_init_container_volume_git_repo.dart';

class const GroupInitContainerVolume({
  /// Boolean as to whether the mounted volume should be an empty directory. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? emptyDir,

  /// A `gitRepo` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<GroupInitContainerVolumeGitRepo?>? gitRepo,

  /// The path on which this volume is to be mounted. Changing this forces a new resource to be created.
  required final pulumi.Input<String> mountPath,

  /// The name of the volume mount. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specify if the volume is to be mounted as read only or not. The default value is `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? readOnly,

  /// A map of secrets that will be mounted as files in the volume. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Exactly one of `emptyDir` volume, `gitRepo` volume, `secret` volume or storage account volume (`shareName`, `storageAccountName`, and `storageAccountKey`) must be specified.
  ///
  /// &gt; **Note:** when using a storage account volume, all of `shareName`, `storageAccountName`, and `storageAccountKey` must be specified.
  ///
  /// &gt; **Note:** The secret values must be supplied as Base64 encoded strings. The secret values are decoded to their original values when mounted in the volume on the container.
  final pulumi.Input<Map<String, String>?>? secret,

  /// The Azure storage share that is to be mounted as a volume. This must be created on the storage account specified as above. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? shareName,

  /// The access key for the Azure Storage account specified as above. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountKey,

  /// The Azure storage account from which the volume is to be mounted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emptyDir': ?emptyDir,
      'gitRepo':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInitContainerVolumeGitRepo,
            Map<String, dynamic>
          >(gitRepo, (value) => value.toMap()),
      'mountPath': mountPath,
      'name': name,
      'readOnly': ?readOnly,
      'secret': ?secret,
      'shareName': ?shareName,
      'storageAccountKey': ?storageAccountKey,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emptyDir: pulumi.decodeOptionalInput(map['emptyDir'], pulumi.decodeBool),
      gitRepo: pulumi.decodeOptionalObjectInput(
        map['gitRepo'],
        GroupInitContainerVolumeGitRepo.fromMap,
      ),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secret: pulumi.decodeOptionalInput(
        map['secret'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
