// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_architecture_containeranalysis_v1beta1.dart';
import 'version_containeranalysis_v1beta1.dart';

/// This represents a particular channel of distribution for a given package. E.g., Debian's jessie-backports dpkg mirror.
class const DistributionContaineranalysisV1beta1({
  /// The CPU architecture for which packages in this distribution channel were built.
  final pulumi.Input<DistributionArchitectureContaineranalysisV1beta1?>?
  architecture,

  /// The cpe_uri in [CPE format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package.
  required final pulumi.Input<String> cpeUri,

  /// The distribution channel-specific description of this package.
  final pulumi.Input<String?>? description,

  /// The latest available version of this package in this distribution channel.
  final pulumi.Input<VersionContaineranalysisV1beta1?>? latestVersion,

  /// A freeform string denoting the maintainer of this package.
  final pulumi.Input<String?>? maintainer,

  /// The distribution channel-specific homepage for this package.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionArchitectureContaineranalysisV1beta1,
            String
          >(architecture, (value) => value.wireValue),
      'cpeUri': cpeUri,
      'description': ?description,
      'latestVersion':
          ?pulumi.Input.mapOptionalInputValue<
            VersionContaineranalysisV1beta1,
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
        DistributionArchitectureContaineranalysisV1beta1.fromValue,
      ),
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      latestVersion: pulumi.decodeOptionalObjectInput(
        map['latestVersion'],
        VersionContaineranalysisV1beta1.fromMap,
      ),
      maintainer: pulumi.decodeOptionalInput(
        map['maintainer'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
