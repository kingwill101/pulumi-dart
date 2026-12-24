// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_output_resource_ami.dart';
import 'get_image_output_resource_container.dart';

class const GetImageOutputResource({
  /// Set of objects with each AMI created.
  required final pulumi.Input<List<GetImageOutputResourceAmi>> amis,

  /// Set of objects with each container image created and stored in the output repository.
  required final pulumi.Input<List<GetImageOutputResourceContainer>> containers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amis':
          pulumi.Input.mapInputValue<
            List<GetImageOutputResourceAmi>,
            List<Map<String, dynamic>>
          >(
            amis,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageOutputResourceAmi,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containers':
          pulumi.Input.mapInputValue<
            List<GetImageOutputResourceContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageOutputResourceContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amis: pulumi.decodeInput(
        map['amis'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageOutputResourceAmi.fromMap),
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageOutputResourceContainer.fromMap,
        ),
      ),
    );
  }
}
