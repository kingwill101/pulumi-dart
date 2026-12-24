// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesRedirFilterUsb({
  /// Controls whether the USB device is allowed for redirection.
  required final pulumi.Input<String> allow,

  /// Specifies the USB class type for the redirection filter.
  final pulumi.Input<double?>? class_,

  /// Sets the product ID of the USB device for the redirection filter.
  final pulumi.Input<double?>? product,

  /// Specifies the vendor ID of the USB device for the redirection filter.
  final pulumi.Input<double?>? vendor,

  /// Sets the version of the USB device for the redirection filter.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': allow,
      'class': ?class_,
      'product': ?product,
      'vendor': ?vendor,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeInput(map['allow'], pulumi.decodeString),
      class_: pulumi.decodeOptionalInput(map['class'], pulumi.decodeNumber),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeNumber),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeNumber),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
