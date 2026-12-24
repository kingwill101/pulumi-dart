// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_response_containeranalysis_v1alpha1.dart';
import 'location_response_containeranalysis_v1alpha1.dart';
import 'version_response_containeranalysis_v1alpha1.dart';

/// This represents how a particular software package may be installed on a system.
class const InstallationResponse({
  /// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
  required final pulumi.Input<String> architecture,

  /// The cpe_uri in [CPE format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package. The cpe_uri will be blank for language packages.
  required final pulumi.Input<String> cpeUri,

  /// Licenses that have been declared by the authors of the package.
  required final pulumi.Input<LicenseResponseContaineranalysisV1alpha1> license,

  /// All of the places within the filesystem versions of this package have been found.
  required final pulumi.Input<List<LocationResponseContaineranalysisV1alpha1>>
  location,

  /// The name of the installed package.
  required final pulumi.Input<String> name,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  required final pulumi.Input<String> packageType,

  /// The version of the package.
  required final pulumi.Input<VersionResponseContaineranalysisV1alpha1> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'cpeUri': cpeUri,
      'license':
          pulumi.Input.mapInputValue<
            LicenseResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(license, (value) => value.toMap()),
      'location':
          pulumi.Input.mapInputValue<
            List<LocationResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            location,
            (value) =>
                pulumi.Input.encodeList<
                  LocationResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'packageType': packageType,
      'version':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      license: pulumi.decodeObjectInput(
        map['license'],
        LicenseResponseContaineranalysisV1alpha1.fromMap,
      ),
      location: pulumi.decodeInput(
        map['location'],
        (value) => pulumi.decodeObjectList(
          value,
          LocationResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
