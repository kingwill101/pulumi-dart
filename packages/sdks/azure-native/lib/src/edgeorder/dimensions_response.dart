// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dimensions of a configuration.
class const DimensionsResponse({
  /// Depth of the device.
  required final pulumi.Input<double> depth,

  /// Height of the device.
  required final pulumi.Input<double> height,

  /// Length of the device.
  required final pulumi.Input<double> length,

  /// Unit for the dimensions of length, height and width.
  required final pulumi.Input<String> lengthHeightUnit,

  /// Weight of the device.
  required final pulumi.Input<double> weight,

  /// Unit for the dimensions of weight.
  required final pulumi.Input<String> weightUnit,

  /// Width of the device.
  required final pulumi.Input<double> width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'depth': depth,
      'height': height,
      'length': length,
      'lengthHeightUnit': lengthHeightUnit,
      'weight': weight,
      'weightUnit': weightUnit,
      'width': width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      depth: pulumi.decodeInput(map['depth'], pulumi.decodeNumber),
      height: pulumi.decodeInput(map['height'], pulumi.decodeNumber),
      length: pulumi.decodeInput(map['length'], pulumi.decodeNumber),
      lengthHeightUnit: pulumi.decodeInput(
        map['lengthHeightUnit'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeNumber),
      weightUnit: pulumi.decodeInput(map['weightUnit'], pulumi.decodeString),
      width: pulumi.decodeInput(map['width'], pulumi.decodeNumber),
    );
  }
}
