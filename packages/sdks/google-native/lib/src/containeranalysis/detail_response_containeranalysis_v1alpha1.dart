// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_response_containeranalysis_v1alpha1.dart';
import 'vulnerability_location_response.dart';

/// Identifies all occurrences of this vulnerability in the package for a specific distro/location For example: glibc in cpe:/o:debian:debian_linux:8 for versions 2.1 - 2.2
class const DetailResponseContaineranalysisV1alpha1({
  /// The cpe_uri in [cpe format] (https://cpe.mitre.org/specification/) in which the vulnerability manifests. Examples include distro or storage location for vulnerable jar. This field can be used as a filter in list requests.
  required final pulumi.Input<String> cpeUri,

  /// A vendor-specific description of this note.
  required final pulumi.Input<String> description,

  /// The fix for this specific package version.
  required final pulumi.Input<VulnerabilityLocationResponse> fixedLocation,

  /// Whether this Detail is obsolete. Occurrences are expected not to point to obsolete details.
  required final pulumi.Input<bool> isObsolete,

  /// The max version of the package in which the vulnerability exists.
  required final pulumi.Input<VersionResponseContaineranalysisV1alpha1>
  maxAffectedVersion,

  /// The min version of the package in which the vulnerability exists.
  required final pulumi.Input<VersionResponseContaineranalysisV1alpha1>
  minAffectedVersion,

  /// The name of the package where the vulnerability was found. This field can be used as a filter in list requests.
  required final pulumi.Input<String> package,

  /// The type of package; whether native or non native(ruby gems, node.js packages etc)
  required final pulumi.Input<String> packageType,

  /// The severity (eg: distro assigned severity) for this vulnerability.
  required final pulumi.Input<String> severityName,

  /// The source from which the information in this Detail was obtained.
  required final pulumi.Input<String> source,

  /// The vendor of the product. e.g. "google"
  required final pulumi.Input<String> vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': cpeUri,
      'description': description,
      'fixedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationResponse,
            Map<String, dynamic>
          >(fixedLocation, (value) => value.toMap()),
      'isObsolete': isObsolete,
      'maxAffectedVersion':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(maxAffectedVersion, (value) => value.toMap()),
      'minAffectedVersion':
          pulumi.Input.mapInputValue<
            VersionResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(minAffectedVersion, (value) => value.toMap()),
      'package': package,
      'packageType': packageType,
      'severityName': severityName,
      'source': source,
      'vendor': vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fixedLocation: pulumi.decodeObjectInput(
        map['fixedLocation'],
        VulnerabilityLocationResponse.fromMap,
      ),
      isObsolete: pulumi.decodeInput(map['isObsolete'], pulumi.decodeBool),
      maxAffectedVersion: pulumi.decodeObjectInput(
        map['maxAffectedVersion'],
        VersionResponseContaineranalysisV1alpha1.fromMap,
      ),
      minAffectedVersion: pulumi.decodeObjectInput(
        map['minAffectedVersion'],
        VersionResponseContaineranalysisV1alpha1.fromMap,
      ),
      package: pulumi.decodeInput(map['package'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      severityName: pulumi.decodeInput(
        map['severityName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      vendor: pulumi.decodeInput(map['vendor'], pulumi.decodeString),
    );
  }
}
