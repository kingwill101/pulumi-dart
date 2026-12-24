// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure FirstParty Managed Certificate provided by other first party resource providers to enable HTTPS.
class const AzureFirstPartyManagedCertificateParameters({
  /// The list of SANs.
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// The type of the secret resource.
  /// Expected value is 'AzureFirstPartyManagedCertificate'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
