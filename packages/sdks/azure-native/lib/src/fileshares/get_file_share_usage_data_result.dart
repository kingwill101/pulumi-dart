// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_usage_data_output_response.dart';

/// Result data returned by getFileShareUsageData.
class const GetFileShareUsageDataResult({
  /// The properties of the file share usage data.
  final FileShareUsageDataOutputResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        FileShareUsageDataOutputResponse.fromMap,
      ),
    );
  }
}
