// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_images.dart';
import 'gallery_extended_location.dart';

class const GalleryTargetExtendedLocation({
  /// Optional. Allows users to provide customer managed keys for encrypting the OS and data disks in the gallery artifact.
  final pulumi.Input<EncryptionImages?>? encryption,

  /// The name of the extended location.
  final pulumi.Input<GalleryExtendedLocation?>? extendedLocation,

  /// The number of replicas of the Image Version to be created per extended location. This property is updatable.
  final pulumi.Input<int?>? extendedLocationReplicaCount,

  /// The name of the region.
  final pulumi.Input<String?>? name,

  /// Specifies the storage account type to be used to store the image. This property is not updatable.
  final pulumi.Input<dynamic>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionImages,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'extendedLocationReplicaCount': ?extendedLocationReplicaCount,
      'name': ?name,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionImages.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        GalleryExtendedLocation.fromMap,
      ),
      extendedLocationReplicaCount: pulumi.decodeOptionalInput(
        map['extendedLocationReplicaCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        (value) => value,
      ),
    );
  }
}
