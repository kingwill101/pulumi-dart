// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'digest_containeranalysis_v1beta1.dart';
import 'distribution_containeranalysis_v1beta1.dart';
import 'license_containeranalysis_v1beta1.dart';
import 'package_architecture_containeranalysis_v1beta1.dart';
import 'version_containeranalysis_v1beta1.dart';

/// Package represents a particular package version.
class const PackageContaineranalysisV1beta1({
  /// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
  final pulumi.Input<PackageArchitectureContaineranalysisV1beta1?>?
  architecture,

  /// The cpe_uri in [CPE format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package. The cpe_uri will be blank for language packages.
  final pulumi.Input<String?>? cpeUri,

  /// The description of this package.
  final pulumi.Input<String?>? description,

  /// Hash value, typically a file digest, that allows unique identification a specific package.
  final pulumi.Input<List<DigestContaineranalysisV1beta1>?>? digest,

  /// The various channels by which a package is distributed.
  final pulumi.Input<List<DistributionContaineranalysisV1beta1>?>? distribution,

  /// Licenses that have been declared by the authors of the package.
  final pulumi.Input<LicenseContaineranalysisV1beta1?>? license,

  /// A freeform text denoting the maintainer of this package.
  final pulumi.Input<String?>? maintainer,

  /// Immutable. The name of the package.
  required final pulumi.Input<String> name,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  final pulumi.Input<String?>? packageType,

  /// The homepage for this package.
  final pulumi.Input<String?>? url,

  /// The version of the package.
  final pulumi.Input<VersionContaineranalysisV1beta1?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            PackageArchitectureContaineranalysisV1beta1,
            String
          >(architecture, (value) => value.wireValue),
      'cpeUri': ?cpeUri,
      'description': ?description,
      'digest':
          ?pulumi.Input.mapOptionalInputValue<
            List<DigestContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            digest,
            (value) =>
                pulumi.Input.encodeList<
                  DigestContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'distribution':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            distribution,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'license':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(license, (value) => value.toMap()),
      'maintainer': ?maintainer,
      'name': name,
      'packageType': ?packageType,
      'url': ?url,
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            VersionContaineranalysisV1beta1,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeEnumOptionalInput(
        map['architecture'],
        PackageArchitectureContaineranalysisV1beta1.fromValue,
      ),
      cpeUri: pulumi.decodeOptionalInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      digest: pulumi.decodeOptionalInput(
        map['digest'],
        (value) => pulumi.decodeObjectList(
          value,
          DigestContaineranalysisV1beta1.fromMap,
        ),
      ),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionContaineranalysisV1beta1.fromMap,
        ),
      ),
      license: pulumi.decodeOptionalObjectInput(
        map['license'],
        LicenseContaineranalysisV1beta1.fromMap,
      ),
      maintainer: pulumi.decodeOptionalInput(
        map['maintainer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        VersionContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
