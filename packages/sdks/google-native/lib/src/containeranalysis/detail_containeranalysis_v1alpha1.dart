// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_containeranalysis_v1alpha1.dart';
import 'vulnerability_location.dart';

/// Identifies all occurrences of this vulnerability in the package for a specific distro/location For example: glibc in cpe:/o:debian:debian_linux:8 for versions 2.1 - 2.2
class const DetailContaineranalysisV1alpha1({
  /// The cpe_uri in [cpe format] (https://cpe.mitre.org/specification/) in which the vulnerability manifests. Examples include distro or storage location for vulnerable jar. This field can be used as a filter in list requests.
  final pulumi.Input<String?>? cpeUri,

  /// A vendor-specific description of this note.
  final pulumi.Input<String?>? description,

  /// The fix for this specific package version.
  final pulumi.Input<VulnerabilityLocation?>? fixedLocation,

  /// Whether this Detail is obsolete. Occurrences are expected not to point to obsolete details.
  final pulumi.Input<bool?>? isObsolete,

  /// The max version of the package in which the vulnerability exists.
  final pulumi.Input<VersionContaineranalysisV1alpha1?>? maxAffectedVersion,

  /// The min version of the package in which the vulnerability exists.
  final pulumi.Input<VersionContaineranalysisV1alpha1?>? minAffectedVersion,

  /// The name of the package where the vulnerability was found. This field can be used as a filter in list requests.
  final pulumi.Input<String?>? package,

  /// The type of package; whether native or non native(ruby gems, node.js packages etc)
  final pulumi.Input<String?>? packageType,

  /// The severity (eg: distro assigned severity) for this vulnerability.
  final pulumi.Input<String?>? severityName,

  /// The source from which the information in this Detail was obtained.
  final pulumi.Input<String?>? source,

  /// The vendor of the product. e.g. "google"
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': ?cpeUri,
      'description': ?description,
      'fixedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityLocation,
            Map<String, dynamic>
          >(fixedLocation, (value) => value.toMap()),
      'isObsolete': ?isObsolete,
      'maxAffectedVersion':
          ?pulumi.Input.mapOptionalInputValue<
            VersionContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(maxAffectedVersion, (value) => value.toMap()),
      'minAffectedVersion':
          ?pulumi.Input.mapOptionalInputValue<
            VersionContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(minAffectedVersion, (value) => value.toMap()),
      'package': ?package,
      'packageType': ?packageType,
      'severityName': ?severityName,
      'source': ?source,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeOptionalInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fixedLocation: pulumi.decodeOptionalObjectInput(
        map['fixedLocation'],
        VulnerabilityLocation.fromMap,
      ),
      isObsolete: pulumi.decodeOptionalInput(
        map['isObsolete'],
        pulumi.decodeBool,
      ),
      maxAffectedVersion: pulumi.decodeOptionalObjectInput(
        map['maxAffectedVersion'],
        VersionContaineranalysisV1alpha1.fromMap,
      ),
      minAffectedVersion: pulumi.decodeOptionalObjectInput(
        map['minAffectedVersion'],
        VersionContaineranalysisV1alpha1.fromMap,
      ),
      package: pulumi.decodeOptionalInput(map['package'], pulumi.decodeString),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      severityName: pulumi.decodeOptionalInput(
        map['severityName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
