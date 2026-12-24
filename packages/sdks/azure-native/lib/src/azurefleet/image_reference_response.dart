// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies information about the image to use. You can specify information about
/// platform images, marketplace images, or virtual machine images. This element is
/// required when you want to use a platform image, marketplace image, or virtual
/// machine image, but is not used in other creation operations. NOTE: Image
/// reference publisher and offer can only be set when you create the scale set.
class const ImageReferenceResponse({
  /// Specified the community gallery image unique id for vm deployment. This can be
  /// fetched from community gallery image GET call.
  final pulumi.Input<String?>? communityGalleryImageId,

  /// Specifies in decimal numbers, the version of platform image or marketplace
  /// image used to create the virtual machine. This readonly field differs from 'version',
  /// only if the value specified in 'version' field is 'latest'.
  required final pulumi.Input<String> exactVersion,

  /// Resource Id
  final pulumi.Input<String?>? id,

  /// Specifies the offer of the platform image or marketplace image used to create
  /// the virtual machine.
  final pulumi.Input<String?>? offer,

  /// The image publisher.
  final pulumi.Input<String?>? publisher,

  /// Specified the shared gallery image unique id for vm deployment. This can be
  /// fetched from shared gallery image GET call.
  final pulumi.Input<String?>? sharedGalleryImageId,

  /// The image SKU.
  final pulumi.Input<String?>? sku,

  /// Specifies the version of the platform image or marketplace image used to create
  /// the virtual machine. The allowed formats are Major.Minor.Build or 'latest'.
  /// Major, Minor, and Build are decimal numbers. Specify 'latest' to use the latest
  /// version of an image available at deploy time. Even if you use 'latest', the VM
  /// image will not automatically update after deploy time even if a new version
  /// becomes available. Please do not use field 'version' for gallery image
  /// deployment, gallery image should always use 'id' field for deployment, to use 'latest'
  /// version of gallery image, just set
  /// '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Compute/galleries/{galleryName}/images/{imageName}'
  /// in the 'id' field without version input.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityGalleryImageId': ?communityGalleryImageId,
      'exactVersion': exactVersion,
      'id': ?id,
      'offer': ?offer,
      'publisher': ?publisher,
      'sharedGalleryImageId': ?sharedGalleryImageId,
      'sku': ?sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityGalleryImageId: pulumi.decodeOptionalInput(
        map['communityGalleryImageId'],
        pulumi.decodeString,
      ),
      exactVersion: pulumi.decodeInput(
        map['exactVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      sharedGalleryImageId: pulumi.decodeOptionalInput(
        map['sharedGalleryImageId'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
