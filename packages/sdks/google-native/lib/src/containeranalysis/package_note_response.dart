// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'digest_response.dart';
import 'distribution_response.dart';
import 'license_response.dart';
import 'version_response.dart';

/// PackageNote represents a particular package version.
class const PackageNoteResponse({
  /// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
  required final pulumi.Input<String> architecture,

  /// The cpe_uri in [CPE format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package. The cpe_uri will be blank for language packages.
  required final pulumi.Input<String> cpeUri,

  /// The description of this package.
  required final pulumi.Input<String> description,

  /// Hash value, typically a file digest, that allows unique identification a specific package.
  required final pulumi.Input<List<DigestResponse>> digest,

  /// Deprecated. The various channels by which a package is distributed.
  required final pulumi.Input<List<DistributionResponse>> distribution,

  /// Licenses that have been declared by the authors of the package.
  required final pulumi.Input<LicenseResponse> license,

  /// A freeform text denoting the maintainer of this package.
  required final pulumi.Input<String> maintainer,

  /// Immutable. The name of the package.
  required final pulumi.Input<String> name,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  required final pulumi.Input<String> packageType,

  /// The homepage for this package.
  required final pulumi.Input<String> url,

  /// The version of the package.
  required final pulumi.Input<VersionResponse> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'cpeUri': cpeUri,
      'description': description,
      'digest':
          pulumi.Input.mapInputValue<
            List<DigestResponse>,
            List<Map<String, dynamic>>
          >(
            digest,
            (value) =>
                pulumi.Input.encodeList<DigestResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'distribution':
          pulumi.Input.mapInputValue<
            List<DistributionResponse>,
            List<Map<String, dynamic>>
          >(
            distribution,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'license':
          pulumi.Input.mapInputValue<LicenseResponse, Map<String, dynamic>>(
            license,
            (value) => value.toMap(),
          ),
      'maintainer': maintainer,
      'name': name,
      'packageType': packageType,
      'url': url,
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
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      digest: pulumi.decodeInput(
        map['digest'],
        (value) => pulumi.decodeObjectList(value, DigestResponse.fromMap),
      ),
      distribution: pulumi.decodeInput(
        map['distribution'],
        (value) => pulumi.decodeObjectList(value, DistributionResponse.fromMap),
      ),
      license: pulumi.decodeObjectInput(
        map['license'],
        LicenseResponse.fromMap,
      ),
      maintainer: pulumi.decodeInput(map['maintainer'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponse.fromMap,
      ),
    );
  }
}
