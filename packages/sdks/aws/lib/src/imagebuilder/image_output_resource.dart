// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_output_resource_ami.dart';
import 'image_output_resource_container.dart';

class const ImageOutputResource({
  /// Set of objects with each AMI created.
  final pulumi.Input<List<ImageOutputResourceAmi>?>? amis,

  /// Set of objects with each container image created and stored in the output repository.
  final pulumi.Input<List<ImageOutputResourceContainer>?>? containers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amis':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageOutputResourceAmi>,
            List<Map<String, dynamic>>
          >(
            amis,
            (value) =>
                pulumi.Input.encodeList<
                  ImageOutputResourceAmi,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageOutputResourceContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  ImageOutputResourceContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amis: pulumi.decodeOptionalInput(
        map['amis'],
        (value) =>
            pulumi.decodeObjectList(value, ImageOutputResourceAmi.fromMap),
      ),
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageOutputResourceContainer.fromMap,
        ),
      ),
    );
  }
}
