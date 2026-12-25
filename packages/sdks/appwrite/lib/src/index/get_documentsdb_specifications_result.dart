import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_documentsdb_specifications_specification.dart';

/// Result data returned by getDocumentsdbSpecifications.
class const GetDocumentsdbSpecificationsResult({
  final String? projectId,
  final List<GetDocumentsdbSpecificationsSpecification>? specifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectId': ?projectId,
      'specifications': ?switch (specifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDocumentsdbSpecificationsSpecification,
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
          GetDocumentsdbSpecificationsSpecification.fromMap,
        ),
      ),
    );
  }
}
