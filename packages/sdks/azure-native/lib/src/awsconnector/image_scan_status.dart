// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scan_status_enum_value.dart';

/// Definition of ImageScanStatus
class const ImageScanStatus({
  /// &lt;p&gt;The description of the image scan status.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The current state of an image scan.&lt;/p&gt;
  final pulumi.Input<ScanStatusEnumValue?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ScanStatusEnumValue,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ScanStatusEnumValue.fromMap,
      ),
    );
  }
}
