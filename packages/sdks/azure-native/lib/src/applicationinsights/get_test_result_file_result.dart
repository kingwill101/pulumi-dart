// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTestResultFile.
class const GetTestResultFileResult({
  /// File contents.
  final String? data,

  /// The URI that can be used to request the next section of the result file in the event the file is too large for a single request.
  final String? nextLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': ?data, 'nextLink': ?nextLink};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptional(map['data'], pulumi.decodeString),
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
    );
  }
}
