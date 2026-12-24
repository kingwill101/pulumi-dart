// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersJson({
  required final pulumi.Input<String> recordRowPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'recordRowPath': recordRowPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordRowPath: pulumi.decodeInput(
        map['recordRowPath'],
        pulumi.decodeString,
      ),
    );
  }
}
