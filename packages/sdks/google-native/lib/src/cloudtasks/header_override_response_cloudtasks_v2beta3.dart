// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_response_cloudtasks_v2beta3.dart';

/// Wraps the Header object.
class const HeaderOverrideResponseCloudtasksV2beta3({
  /// header embodying a key and a value.
  required final pulumi.Input<HeaderResponseCloudtasksV2beta3> header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header':
          pulumi.Input.mapInputValue<
            HeaderResponseCloudtasksV2beta3,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeObjectInput(
        map['header'],
        HeaderResponseCloudtasksV2beta3.fromMap,
      ),
    );
  }
}
