// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataLakeAnalyticsSchemaPropertiesResponse({
  /// DataLake Store Account Name
  final pulumi.Input<String?>? dataLakeStoreAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLakeStoreAccountName': ?dataLakeStoreAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLakeStoreAccountName: pulumi.decodeOptionalInput(
        map['dataLakeStoreAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
