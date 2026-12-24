import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetCreateRequestQuery({
  /// The SQL/PostgreSQL/MySQL datastore name.
  final pulumi.Input<String?>? datastoreName,

  /// SQL Quey.
  final pulumi.Input<String?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datastoreName': ?datastoreName, 'query': ?query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreName: pulumi.decodeOptionalInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
    );
  }
}
