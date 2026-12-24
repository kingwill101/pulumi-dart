// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableExportIncrementalExportSpecification({
  final pulumi.Input<String?>? exportFromTime,
  final pulumi.Input<String?>? exportToTime,
  final pulumi.Input<String?>? exportViewType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportFromTime': ?exportFromTime,
      'exportToTime': ?exportToTime,
      'exportViewType': ?exportViewType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportFromTime: pulumi.decodeOptionalInput(
        map['exportFromTime'],
        pulumi.decodeString,
      ),
      exportToTime: pulumi.decodeOptionalInput(
        map['exportToTime'],
        pulumi.decodeString,
      ),
      exportViewType: pulumi.decodeOptionalInput(
        map['exportViewType'],
        pulumi.decodeString,
      ),
    );
  }
}
