// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFunctions.
class const GetFunctionsResult({
  /// List of Lambda Function ARNs.
  final List<String>? functionArns,

  /// List of Lambda Function names.
  final List<String>? functionNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionArns': ?functionArns,
      'functionNames': ?functionNames,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionArns: pulumi.decodeOptional(
        map['functionArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functionNames: pulumi.decodeOptional(
        map['functionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
