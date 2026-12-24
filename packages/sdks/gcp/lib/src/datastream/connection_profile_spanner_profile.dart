// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileSpannerProfile({
  /// The full project and resource path for Spanner database. Format:
  /// projects/{project}/instances/{instance}/databases/{database}.
  required final pulumi.Input<String> database,

  /// The regional Spanner endpoint. Format:
  /// https://spanner.{region}.rep.googleapis.com.
  final pulumi.Input<String?>? host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'database': database, 'host': ?host};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
    );
  }
}
