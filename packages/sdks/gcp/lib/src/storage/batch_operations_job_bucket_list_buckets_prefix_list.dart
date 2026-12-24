// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchOperationsJobBucketListBucketsPrefixList({
  /// (Optional)
  final pulumi.Input<List<String>?>? includedObjectPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'includedObjectPrefixes': ?includedObjectPrefixes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedObjectPrefixes: pulumi.decodeOptionalInput(
        map['includedObjectPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
