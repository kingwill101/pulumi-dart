// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetPhysicalTableMapS3SourceUploadSetting({
  required final pulumi.Input<bool> containsHeader,
  required final pulumi.Input<String> delimiter,
  required final pulumi.Input<String> format,
  required final pulumi.Input<int> startFromRow,
  required final pulumi.Input<String> textQualifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containsHeader': containsHeader,
      'delimiter': delimiter,
      'format': format,
      'startFromRow': startFromRow,
      'textQualifier': textQualifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containsHeader: pulumi.decodeInput(
        map['containsHeader'],
        pulumi.decodeBool,
      ),
      delimiter: pulumi.decodeInput(map['delimiter'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      startFromRow: pulumi.decodeInput(map['startFromRow'], pulumi.decodeInt),
      textQualifier: pulumi.decodeInput(
        map['textQualifier'],
        pulumi.decodeString,
      ),
    );
  }
}
