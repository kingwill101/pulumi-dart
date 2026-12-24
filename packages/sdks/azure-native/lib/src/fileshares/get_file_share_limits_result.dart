// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_limits_output_response.dart';

/// Result data returned by getFileShareLimits.
class const GetFileShareLimitsResult({
  /// The properties of the file share limits.
  final FileShareLimitsOutputResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        FileShareLimitsOutputResponse.fromMap,
      ),
    );
  }
}
