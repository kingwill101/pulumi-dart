// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceCollectionCloudformation({
  /// Array of the names of the AWS CloudFormation stacks. If `type` is `AWS_SERVICE` (all account resources) this array should be a single item containing a wildcard (`"*"`).
  required final pulumi.Input<List<String>> stackNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'stackNames': stackNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stackNames: pulumi.decodeInput(
        map['stackNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
