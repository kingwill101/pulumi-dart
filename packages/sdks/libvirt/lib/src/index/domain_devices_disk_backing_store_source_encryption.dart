// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_encryption_secret.dart';

class const DomainDevicesDiskBackingStoreSourceEncryption({
  /// Specifies the encryption engine utilized for encrypting the disk.
  final pulumi.Input<String?>? engine,

  /// Configures the format of the encrypted disk storage, determining how the data is stored and accessed.
  final pulumi.Input<String?>? format,

  /// Specifies the secrets used for encryption, which can include various elements needed for accessing encrypted data.
  final pulumi.Input<
    List<DomainDevicesDiskBackingStoreSourceEncryptionSecret>?
  >?
  secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?engine,
      'format': ?format,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceEncryptionSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceEncryptionSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskBackingStoreSourceEncryptionSecret.fromMap,
        ),
      ),
    );
  }
}
