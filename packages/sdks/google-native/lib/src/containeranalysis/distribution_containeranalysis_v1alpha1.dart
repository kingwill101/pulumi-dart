// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_architecture_containeranalysis_v1alpha1.dart';
import 'version_containeranalysis_v1alpha1.dart';

/// This represents a particular channel of distribution for a given package. e.g. Debian's jessie-backports dpkg mirror
class const DistributionContaineranalysisV1alpha1({
  /// The CPU architecture for which packages in this distribution channel were built
  final pulumi.Input<DistributionArchitectureContaineranalysisV1alpha1?>?
  architecture,

  /// The cpe_uri in [cpe format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package.
  final pulumi.Input<String?>? cpeUri,

  /// The distribution channel-specific description of this package.
  final pulumi.Input<String?>? description,

  /// The latest available version of this package in this distribution channel.
  final pulumi.Input<VersionContaineranalysisV1alpha1?>? latestVersion,

  /// A freeform string denoting the maintainer of this package.
  final pulumi.Input<String?>? maintainer,

  /// The distribution channel-specific homepage for this package.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionArchitectureContaineranalysisV1alpha1,
            String
          >(architecture, (value) => value.wireValue),
      'cpeUri': ?cpeUri,
      'description': ?description,
      'latestVersion':
          ?pulumi.Input.mapOptionalInputValue<
            VersionContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(latestVersion, (value) => value.toMap()),
      'maintainer': ?maintainer,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeEnumOptionalInput(
        map['architecture'],
        DistributionArchitectureContaineranalysisV1alpha1.fromValue,
      ),
      cpeUri: pulumi.decodeOptionalInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      latestVersion: pulumi.decodeOptionalObjectInput(
        map['latestVersion'],
        VersionContaineranalysisV1alpha1.fromMap,
      ),
      maintainer: pulumi.decodeOptionalInput(
        map['maintainer'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
