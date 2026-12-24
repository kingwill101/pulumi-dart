// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_response.dart';

/// An occurrence of a particular package installation found within a system's filesystem. E.g., glibc was found in `/var/lib/dpkg/status`.
class const LocationResponse({
  /// Deprecated. The CPE URI in [CPE format](https://cpe.mitre.org/specification/)
  required final pulumi.Input<String> cpeUri,

  /// The path from which we gathered that this package/version is installed.
  required final pulumi.Input<String> path,

  /// Deprecated. The version installed at this location.
  required final pulumi.Input<VersionResponse> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': cpeUri,
      'path': path,
      'version':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            version,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponse.fromMap,
      ),
    );
  }
}
