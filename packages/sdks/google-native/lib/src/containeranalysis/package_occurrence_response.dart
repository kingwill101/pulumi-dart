// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_response.dart';
import 'location_response.dart';
import 'version_response.dart';

/// Details on how a particular software package was installed on a system.
class const PackageOccurrenceResponse({
  /// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
  required final pulumi.Input<String> architecture,

  /// The cpe_uri in [CPE format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package. The cpe_uri will be blank for language packages.
  required final pulumi.Input<String> cpeUri,

  /// Licenses that have been declared by the authors of the package.
  required final pulumi.Input<LicenseResponse> license,

  /// All of the places within the filesystem versions of this package have been found.
  required final pulumi.Input<List<LocationResponse>> location,

  /// The name of the installed package.
  required final pulumi.Input<String> name,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  required final pulumi.Input<String> packageType,

  /// The version of the package.
  required final pulumi.Input<VersionResponse> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'cpeUri': cpeUri,
      'license':
          pulumi.Input.mapInputValue<LicenseResponse, Map<String, dynamic>>(
            license,
            (value) => value.toMap(),
          ),
      'location':
          pulumi.Input.mapInputValue<
            List<LocationResponse>,
            List<Map<String, dynamic>>
          >(
            location,
            (value) =>
                pulumi.Input.encodeList<LocationResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
      'packageType': packageType,
      'version':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            version,
            (value) => value.toMap(),
          ),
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
        LicenseResponse.fromMap,
      ),
      location: pulumi.decodeInput(
        map['location'],
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponse.fromMap,
      ),
    );
  }
}
