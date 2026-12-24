// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetObjectFilterSourceObjectIdentifierMongodbIdentifier({
  /// The MongoDB collection name.
  required final pulumi.Input<String> collection,

  /// The MongoDB database name.
  required final pulumi.Input<String> database,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'collection': collection, 'database': database};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeInput(map['collection'], pulumi.decodeString),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
    );
  }
}
