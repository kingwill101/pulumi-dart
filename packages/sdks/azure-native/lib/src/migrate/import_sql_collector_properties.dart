import 'package:pulumi/pulumi.dart' as pulumi;

/// Import SQL Collector properties class.
class const ImportSqlCollectorProperties({
  /// The sql db extended details.
  final pulumi.Input<String?>? discoverySiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'discoverySiteId': ?discoverySiteId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
