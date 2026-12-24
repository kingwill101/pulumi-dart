// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_response_containeranalysis_v1alpha1.dart';

/// An occurrence of a particular package installation found within a system's filesystem. e.g. glibc was found in /var/lib/dpkg/status
class const LocationResponseContaineranalysisV1alpha1({
  /// Deprecated. The cpe_uri in [cpe format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package.
  required final pulumi.Input<String> cpeUri,

  /// The path from which we gathered that this package/version is installed.
  required final pulumi.Input<String> path,

  /// Deprecated. The version installed at this location.
  required final pulumi.Input<VersionResponseContaineranalysisV1alpha1> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': cpeUri,
      'path': path,
      'version':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
