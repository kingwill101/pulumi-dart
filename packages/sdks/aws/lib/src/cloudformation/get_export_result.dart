// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExport.
class const GetExportResult({
  /// ARN of stack that contains the exported output name and value.
  final String? exportingStackId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// Value from CloudFormation export identified by the export name found from [list-exports](http://docs.aws.amazon.com/cli/latest/reference/cloudformation/list-exports.html)
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportingStackId': ?exportingStackId,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportingStackId: pulumi.decodeOptional(
        map['exportingStackId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
