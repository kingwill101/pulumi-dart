// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gi_versions_gi_version.dart';

/// Result data returned by getGiVersions.
class const GetGiVersionsResult({
  /// Information about a specific version of Oracle Grid Infrastructure (GI) software that can be installed on a VM cluster.
  final List<GetGiVersionsGiVersion>? giVersions,
  final String? region,
  final String? shape,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'giVersions': ?switch (giVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGiVersionsGiVersion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'shape': ?shape,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      giVersions: pulumi.decodeOptional(
        map['giVersions'],
        (value) =>
            pulumi.decodeObjectList(value, GetGiVersionsGiVersion.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
    );
  }
}
