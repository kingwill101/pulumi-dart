// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_cloudtasks_v2beta3.dart';

/// Wraps the Header object.
class const HeaderOverrideCloudtasksV2beta3({
  /// header embodying a key and a value.
  final pulumi.Input<HeaderCloudtasksV2beta3?>? header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            HeaderCloudtasksV2beta3,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        HeaderCloudtasksV2beta3.fromMap,
      ),
    );
  }
}
