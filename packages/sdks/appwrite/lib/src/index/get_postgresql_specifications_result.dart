import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_postgresql_specifications_specification.dart';

/// Result data returned by getPostgresqlSpecifications.
class const GetPostgresqlSpecificationsResult({
  final String? projectId,
  final List<GetPostgresqlSpecificationsSpecification>? specifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectId': ?projectId,
      'specifications': ?switch (specifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPostgresqlSpecificationsSpecification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      specifications: pulumi.decodeOptional(
        map['specifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPostgresqlSpecificationsSpecification.fromMap,
        ),
      ),
    );
  }
}
