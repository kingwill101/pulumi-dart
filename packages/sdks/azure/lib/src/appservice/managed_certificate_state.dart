// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedCertificate resources.
class const ManagedCertificateState({
  /// The Canonical Name of the Certificate.
  final pulumi.Input<String?>? canonicalName,

  /// The ID of the App Service Custom Hostname Binding for the Certificate. Changing this forces a new App Service Managed Certificate to be created.
  final pulumi.Input<String?>? customHostnameBindingId,

  /// The expiration date of the Certificate.
  final pulumi.Input<String?>? expirationDate,

  /// The friendly name of the Certificate.
  final pulumi.Input<String?>? friendlyName,

  /// The list of Host Names for the Certificate.
  final pulumi.Input<List<String>?>? hostNames,

  /// The Start date for the Certificate.
  final pulumi.Input<String?>? issueDate,

  /// The issuer of the Certificate.
  final pulumi.Input<String?>? issuer,

  /// The Subject Name for the Certificate.
  final pulumi.Input<String?>? subjectName,

  /// A mapping of tags which should be assigned to the App Service Managed Certificate.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Certificate Thumbprint.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalName': ?canonicalName,
      'customHostnameBindingId': ?customHostnameBindingId,
      'expirationDate': ?expirationDate,
      'friendlyName': ?friendlyName,
      'hostNames': ?hostNames,
      'issueDate': ?issueDate,
      'issuer': ?issuer,
      'subjectName': ?subjectName,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalName: pulumi.decodeOptionalInput(
        map['canonicalName'],
        pulumi.decodeString,
      ),
      customHostnameBindingId: pulumi.decodeOptionalInput(
        map['customHostnameBindingId'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      issueDate: pulumi.decodeOptionalInput(
        map['issueDate'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
