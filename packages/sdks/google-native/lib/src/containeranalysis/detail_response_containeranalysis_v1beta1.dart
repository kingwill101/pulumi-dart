// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_response_containeranalysis_v1beta1.dart';
import 'vulnerability_location_response_containeranalysis_v1beta1.dart';

/// Identifies all appearances of this vulnerability in the package for a specific distro/location. For example: glibc in cpe:/o:debian:debian_linux:8 for versions 2.1 - 2.2
class const DetailResponseContaineranalysisV1beta1({
  /// The CPE URI in [cpe format](https://cpe.mitre.org/specification/) in which the vulnerability manifests. Examples include distro or storage location for vulnerable jar.
  required final pulumi.Input<String> cpeUri,

  /// A vendor-specific description of this note.
  required final pulumi.Input<String> description,

  /// The fix for this specific package version.
  required final pulumi.Input<
    VulnerabilityLocationResponseContaineranalysisV1beta1
  >
  fixedLocation,

  /// Whether this detail is obsolete. Occurrences are expected not to point to obsolete details.
  required final pulumi.Input<bool> isObsolete,

  /// The max version of the package in which the vulnerability exists.
  required final pulumi.Input<VersionResponseContaineranalysisV1beta1>
  maxAffectedVersion,

  /// The min version of the package in which the vulnerability exists.
  required final pulumi.Input<VersionResponseContaineranalysisV1beta1>
  minAffectedVersion,

  /// The name of the package where the vulnerability was found.
  required final pulumi.Input<String> package,

  /// The type of package; whether native or non native(ruby gems, node.js packages etc).
  required final pulumi.Input<String> packageType,

  /// The severity (eg: distro assigned severity) for this vulnerability.
  required final pulumi.Input<String> severityName,

  /// The source from which the information in this Detail was obtained.
  required final pulumi.Input<String> source,

  /// The time this information was last changed at the source. This is an upstream timestamp from the underlying information source - e.g. Ubuntu security tracker.
  required final pulumi.Input<String> sourceUpdateTime,

  /// The name of the vendor of the product.
  required final pulumi.Input<String> vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': cpeUri,
      'description': description,
      'fixedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(fixedLocation, (value) => value.toMap()),
      'isObsolete': isObsolete,
      'maxAffectedVersion':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(maxAffectedVersion, (value) => value.toMap()),
      'minAffectedVersion':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(minAffectedVersion, (value) => value.toMap()),
      'package': package,
      'packageType': packageType,
      'severityName': severityName,
      'source': source,
      'sourceUpdateTime': sourceUpdateTime,
      'vendor': vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fixedLocation: pulumi.decodeObjectInput(
        map['fixedLocation'],
        VulnerabilityLocationResponseContaineranalysisV1beta1.fromMap,
      ),
      isObsolete: pulumi.decodeInput(map['isObsolete'], pulumi.decodeBool),
      maxAffectedVersion: pulumi.decodeObjectInput(
        map['maxAffectedVersion'],
        VersionResponseContaineranalysisV1beta1.fromMap,
      ),
      minAffectedVersion: pulumi.decodeObjectInput(
        map['minAffectedVersion'],
        VersionResponseContaineranalysisV1beta1.fromMap,
      ),
      package: pulumi.decodeInput(map['package'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      severityName: pulumi.decodeInput(
        map['severityName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourceUpdateTime: pulumi.decodeInput(
        map['sourceUpdateTime'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeInput(map['vendor'], pulumi.decodeString),
    );
  }
}
