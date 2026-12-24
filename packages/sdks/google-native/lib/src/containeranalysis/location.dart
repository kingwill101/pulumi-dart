// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version.dart';

/// An occurrence of a particular package installation found within a system's filesystem. E.g., glibc was found in `/var/lib/dpkg/status`.
class const Location({
  /// Deprecated. The CPE URI in [CPE format](https://cpe.mitre.org/specification/)
  final pulumi.Input<String?>? cpeUri,

  /// The path from which we gathered that this package/version is installed.
  final pulumi.Input<String?>? path,

  /// Deprecated. The version installed at this location.
  final pulumi.Input<Version?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': ?cpeUri,
      'path': ?path,
      'version':
          ?pulumi.Input.mapOptionalInputValue<Version, Map<String, dynamic>>(
            version,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeOptionalInput(map['cpeUri'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        Version.fromMap,
      ),
    );
  }
}
