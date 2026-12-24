// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The image reference properties.
class const ImageReferenceResponse({
  /// Specifies in decimal numbers, the exact version of image used to create the virtual machine.
  final pulumi.Input<String?>? exactVersion,

  /// Specifies the offer of the image used to create the virtual machine.
  final pulumi.Input<String?>? offer,

  /// The image publisher.
  final pulumi.Input<String?>? publisher,

  /// The image SKU.
  final pulumi.Input<String?>? sku,

  /// Specifies the version of the image used to create the virtual machine. The allowed formats are Major.Minor.Build or 'latest'. Major, Minor, and Build are decimal numbers. Specify 'latest' to use the latest version of an image available at deploy time. Even if you use 'latest', the VM image will not automatically update after deploy time even if a new version becomes available.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactVersion': ?exactVersion,
      'offer': ?offer,
      'publisher': ?publisher,
      'sku': ?sku,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactVersion: pulumi.decodeOptionalInput(
        map['exactVersion'],
        pulumi.decodeString,
      ),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
