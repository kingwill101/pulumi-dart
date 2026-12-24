// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_disk_image_response.dart';
import 'os_disk_image_response.dart';

/// Result data returned by listProductDetails.
class const ListProductDetailsResult({
  /// Specifies kind of compute role included in the package.
  final String? computeRole,

  /// List of attached data disks.
  final List<DataDiskImageResponse>? dataDiskImages,

  /// The URI to the .azpkg file that provides information required for showing product in the gallery.
  final String? galleryPackageBlobSasUri,

  /// Specifies if product is a Virtual Machine Extension.
  final bool? isSystemExtension,

  /// OS disk image used by product.
  final OsDiskImageResponse? osDiskImage,

  /// Specifies the kind of the product (virtualMachine or virtualMachineExtension).
  final String? productKind,

  /// Indicates if specified product supports multiple extensions.
  final bool? supportMultipleExtensions,

  /// The URI.
  final String? uri,

  /// Specifies product version.
  final String? version,

  /// Specifies operating system used by the product.
  final String? vmOsType,

  /// Indicates if virtual machine Scale Set is enabled in the specified product.
  final bool? vmScaleSetEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeRole': ?computeRole,
      'dataDiskImages': ?switch (dataDiskImages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DataDiskImageResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'galleryPackageBlobSasUri': ?galleryPackageBlobSasUri,
      'isSystemExtension': ?isSystemExtension,
      'osDiskImage': ?osDiskImage?.toMap(),
      'productKind': ?productKind,
      'supportMultipleExtensions': ?supportMultipleExtensions,
      'uri': ?uri,
      'version': ?version,
      'vmOsType': ?vmOsType,
      'vmScaleSetEnabled': ?vmScaleSetEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeRole: pulumi.decodeOptional(
        map['computeRole'],
        pulumi.decodeString,
      ),
      dataDiskImages: pulumi.decodeOptional(
        map['dataDiskImages'],
        (value) =>
            pulumi.decodeObjectList(value, DataDiskImageResponse.fromMap),
      ),
      galleryPackageBlobSasUri: pulumi.decodeOptional(
        map['galleryPackageBlobSasUri'],
        pulumi.decodeString,
      ),
      isSystemExtension: pulumi.decodeOptional(
        map['isSystemExtension'],
        pulumi.decodeBool,
      ),
      osDiskImage: pulumi.decodeNullableObject(
        map['osDiskImage'],
        OsDiskImageResponse.fromMap,
      ),
      productKind: pulumi.decodeOptional(
        map['productKind'],
        pulumi.decodeString,
      ),
      supportMultipleExtensions: pulumi.decodeOptional(
        map['supportMultipleExtensions'],
        pulumi.decodeBool,
      ),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      vmOsType: pulumi.decodeOptional(map['vmOsType'], pulumi.decodeString),
      vmScaleSetEnabled: pulumi.decodeOptional(
        map['vmScaleSetEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
