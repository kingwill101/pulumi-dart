// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_versions_image_version.dart';

/// Result data returned by getImageVersions.
class const GetImageVersionsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of composer image versions available in the given project and location. Each `imageVersion` contains:
  final List<GetImageVersionsImageVersion>? imageVersions,
  final String? project,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'imageVersions': ?switch (imageVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageVersionsImageVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageVersions: pulumi.decodeOptional(
        map['imageVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageVersionsImageVersion.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
