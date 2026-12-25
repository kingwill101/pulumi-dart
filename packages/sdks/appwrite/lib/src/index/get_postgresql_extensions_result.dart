import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_postgresql_extensions_metadata.dart';

/// Result data returned by getPostgresqlExtensions.
class const GetPostgresqlExtensionsResult({
  final List<String>? availables,
  final String? databaseId,
  final List<String>? installeds,
  final List<GetPostgresqlExtensionsMetadata>? metadatas,
  final String? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availables': ?availables,
      'databaseId': ?databaseId,
      'installeds': ?installeds,
      'metadatas': ?switch (metadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPostgresqlExtensionsMetadata,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availables: pulumi.decodeOptional(
        map['availables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      databaseId: pulumi.decodeOptional(map['databaseId'], pulumi.decodeString),
      installeds: pulumi.decodeOptional(
        map['installeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadatas: pulumi.decodeOptional(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPostgresqlExtensionsMetadata.fromMap,
        ),
      ),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
    );
  }
}
