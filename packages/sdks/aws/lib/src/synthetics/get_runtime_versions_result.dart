// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_runtime_versions_runtime_version.dart';

/// Result data returned by getRuntimeVersions.
class const GetRuntimeVersionsResult({
  /// Name of the AWS region from which runtime versions are fetched.
  final String? id,
  final String? region,

  /// List of runtime versions. See `runtimeVersions` attribute reference.
  final List<GetRuntimeVersionsRuntimeVersion>? runtimeVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'runtimeVersions': ?switch (runtimeVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRuntimeVersionsRuntimeVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      runtimeVersions: pulumi.decodeOptional(
        map['runtimeVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRuntimeVersionsRuntimeVersion.fromMap,
        ),
      ),
    );
  }
}
