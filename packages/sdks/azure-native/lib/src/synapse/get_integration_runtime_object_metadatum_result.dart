// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIntegrationRuntimeObjectMetadatum.
class const GetIntegrationRuntimeObjectMetadatumResult({
  /// The link to the next page of results, if any remaining results exist.
  final String? nextLink,

  /// List of SSIS object metadata.
  final List<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextLink': ?nextLink, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
