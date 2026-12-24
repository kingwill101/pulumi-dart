// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Activity query definitions
class const ActivityEntityQueriesPropertiesResponseQueryDefinitions({
  /// The Activity query to run on a given entity
  final pulumi.Input<String?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': ?query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
    );
  }
}
