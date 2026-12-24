// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourceCollectionCloudformation({
  /// Array of the names of the AWS CloudFormation stacks.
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
