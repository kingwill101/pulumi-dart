// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_volume_item_response.dart';

/// Volume definitions for the Container App.
class const VolumeResponse({
  /// Mount options used while mounting the Azure file share or NFS Azure file share. Must be a comma-separated string.
  final pulumi.Input<String?>? mountOptions,

  /// Volume name.
  final pulumi.Input<String?>? name,

  /// List of secrets to be added in volume. If no secrets are provided, all secrets in collection will be added to volume.
  final pulumi.Input<List<SecretVolumeItemResponse>?>? secrets,

  /// Name of storage resource. No need to provide for EmptyDir and Secret.
  final pulumi.Input<String?>? storageName,

  /// Storage type for the volume. If not provided, use EmptyDir.
  final pulumi.Input<String?>? storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions': ?mountOptions,
      'name': ?name,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretVolumeItemResponse>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  SecretVolumeItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageName': ?storageName,
      'storageType': ?storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, SecretVolumeItemResponse.fromMap),
      ),
      storageName: pulumi.decodeOptionalInput(
        map['storageName'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
    );
  }
}
