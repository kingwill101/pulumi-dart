// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskGeometry({
  /// Specifies the number of cylinders in the disk geometry, affecting how the disk's storage is organized.
  required final pulumi.Input<double> cylinders,

  /// Sets the number of headers in the disk geometry, impacting data accessibility and organization.
  required final pulumi.Input<double> headers,

  /// Configures the number of sectors per track in the disk's geometry, influencing data density and performance.
  required final pulumi.Input<double> sectors,

  /// Indicates the type of translation used for the disk geometry, affecting how it maps its virtual space to physical storage.
  final pulumi.Input<String?>? trans,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cylinders': cylinders,
      'headers': headers,
      'sectors': sectors,
      'trans': ?trans,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cylinders: pulumi.decodeInput(map['cylinders'], pulumi.decodeNumber),
      headers: pulumi.decodeInput(map['headers'], pulumi.decodeNumber),
      sectors: pulumi.decodeInput(map['sectors'], pulumi.decodeNumber),
      trans: pulumi.decodeOptionalInput(map['trans'], pulumi.decodeString),
    );
  }
}
