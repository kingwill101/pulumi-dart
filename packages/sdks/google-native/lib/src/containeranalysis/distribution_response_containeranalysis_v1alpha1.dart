// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_response_containeranalysis_v1alpha1.dart';

/// This represents a particular channel of distribution for a given package. e.g. Debian's jessie-backports dpkg mirror
class const DistributionResponseContaineranalysisV1alpha1({
  /// The CPU architecture for which packages in this distribution channel were built
  required final pulumi.Input<String> architecture,

  /// The cpe_uri in [cpe format](https://cpe.mitre.org/specification/) denoting the package manager version distributing a package.
  required final pulumi.Input<String> cpeUri,

  /// The distribution channel-specific description of this package.
  required final pulumi.Input<String> description,

  /// The latest available version of this package in this distribution channel.
  required final pulumi.Input<VersionResponseContaineranalysisV1alpha1>
  latestVersion,

  /// A freeform string denoting the maintainer of this package.
  required final pulumi.Input<String> maintainer,

  /// The distribution channel-specific homepage for this package.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'cpeUri': cpeUri,
      'description': description,
      'latestVersion':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(latestVersion, (value) => value.toMap()),
      'maintainer': maintainer,
      'url': url,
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
      latestVersion: pulumi.decodeObjectInput(
        map['latestVersion'],
        VersionResponseContaineranalysisV1alpha1.fromMap,
      ),
      maintainer: pulumi.decodeInput(map['maintainer'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
