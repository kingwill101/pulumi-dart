// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_store_private_end_points_format_response.dart';

/// Result data returned by listArtifactStorePrivateEndPoints.
class const ListArtifactStorePrivateEndPointsResult({
  /// The URI to get the next set of results.
  final String? nextLink,

  /// A list of private endpoints.
  final List<ArtifactStorePrivateEndPointsFormatResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ArtifactStorePrivateEndPointsFormatResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ArtifactStorePrivateEndPointsFormatResponse.fromMap,
        ),
      ),
    );
  }
}
