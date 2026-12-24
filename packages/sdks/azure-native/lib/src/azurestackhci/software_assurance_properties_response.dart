// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Software Assurance properties of the cluster.
class const SoftwareAssurancePropertiesResponse({
  /// TimeStamp denoting the latest SA benefit applicability is validated.
  required final pulumi.Input<String> lastUpdated,

  /// Customer Intent for Software Assurance Benefit.
  final pulumi.Input<String?>? softwareAssuranceIntent,

  /// Status of the Software Assurance for the cluster.
  required final pulumi.Input<String> softwareAssuranceStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdated': lastUpdated,
      'softwareAssuranceIntent': ?softwareAssuranceIntent,
      'softwareAssuranceStatus': softwareAssuranceStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      softwareAssuranceIntent: pulumi.decodeOptionalInput(
        map['softwareAssuranceIntent'],
        pulumi.decodeString,
      ),
      softwareAssuranceStatus: pulumi.decodeInput(
        map['softwareAssuranceStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
