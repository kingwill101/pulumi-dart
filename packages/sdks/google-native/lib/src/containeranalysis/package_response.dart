// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'digest_response_containeranalysis_v1alpha1.dart';
import 'distribution_response_containeranalysis_v1alpha1.dart';
import 'license_response_containeranalysis_v1alpha1.dart';
import 'version_response_containeranalysis_v1alpha1.dart';

/// This represents a particular package that is distributed over various channels. e.g. glibc (aka libc6) is distributed by many, at various versions.
class const PackageResponse({
  /// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
  required final pulumi.Input<String> architecture,

  /// The cpe_uri in [CPE format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package. The cpe_uri will be blank for language packages.
  required final pulumi.Input<String> cpeUri,

  /// The description of this package.
  required final pulumi.Input<String> description,

  /// Hash value, typically a file digest, that allows unique identification a specific package.
  required final pulumi.Input<List<DigestResponseContaineranalysisV1alpha1>>
  digest,

  /// The various channels by which a package is distributed.
  required final pulumi.Input<
    List<DistributionResponseContaineranalysisV1alpha1>
  >
  distribution,

  /// Licenses that have been declared by the authors of the package.
  required final pulumi.Input<LicenseResponseContaineranalysisV1alpha1> license,

  /// A freeform text denoting the maintainer of this package.
  required final pulumi.Input<String> maintainer,

  /// The name of the package.
  required final pulumi.Input<String> name,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  required final pulumi.Input<String> packageType,

  /// The homepage for this package.
  required final pulumi.Input<String> url,

  /// The version of the package.
  required final pulumi.Input<VersionResponseContaineranalysisV1alpha1> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'cpeUri': cpeUri,
      'description': description,
      'digest':
          pulumi.Input.mapInputValue<
            List<DigestResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            digest,
            (value) =>
                pulumi.Input.encodeList<
                  DigestResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'distribution':
          pulumi.Input.mapInputValue<
            List<DistributionResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            distribution,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'license':
          pulumi.Input.mapInputValue<
            LicenseResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(license, (value) => value.toMap()),
      'maintainer': maintainer,
      'name': name,
      'packageType': packageType,
      'url': url,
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
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      digest: pulumi.decodeInput(
        map['digest'],
        (value) => pulumi.decodeObjectList(
          value,
          DigestResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      distribution: pulumi.decodeInput(
        map['distribution'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      license: pulumi.decodeObjectInput(
        map['license'],
        LicenseResponseContaineranalysisV1alpha1.fromMap,
      ),
      maintainer: pulumi.decodeInput(map['maintainer'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
