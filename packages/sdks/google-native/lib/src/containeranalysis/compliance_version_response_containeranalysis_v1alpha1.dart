// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the CIS benchmark version that is applicable to a given OS and os version.
class const ComplianceVersionResponseContaineranalysisV1alpha1({
  /// The name of the document that defines this benchmark, e.g. "CIS Container-Optimized OS".
  required final pulumi.Input<String> benchmarkDocument,

  /// The CPE URI (https://cpe.mitre.org/specification/) this benchmark is applicable to.
  required final pulumi.Input<String> cpeUri,

  /// The version of the benchmark. This is set to the version of the OS-specific CIS document the benchmark is defined in.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'benchmarkDocument': benchmarkDocument,
      'cpeUri': cpeUri,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      benchmarkDocument: pulumi.decodeInput(
        map['benchmarkDocument'],
        pulumi.decodeString,
      ),
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
