// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_template_properties_response_vm_boot.dart';

/// Specifies optimization to be performed on image.
class const ImageTemplatePropertiesResponseOptimize({
  /// Optimization is applied on the image for a faster VM boot.
  final pulumi.Input<ImageTemplatePropertiesResponseVmBoot?>? vmBoot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vmBoot':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTemplatePropertiesResponseVmBoot,
            Map<String, dynamic>
          >(vmBoot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmBoot: pulumi.decodeOptionalObjectInput(
        map['vmBoot'],
        ImageTemplatePropertiesResponseVmBoot.fromMap,
      ),
    );
  }
}
