// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the provider properties.
class const SapNetWeaverProviderInstancePropertiesResponse({
  /// The provider type. For example, the value can be SapHana.
  /// Expected value is 'SapNetWeaver'.
  required final pulumi.Input<String> providerType,

  /// Gets or sets the SAP Client ID.
  final pulumi.Input<String?>? sapClientId,

  /// Gets or sets the list of HostFile Entries
  final pulumi.Input<List<String>?>? sapHostFileEntries,

  /// Gets or sets the target virtual machine IP Address/FQDN.
  final pulumi.Input<String?>? sapHostname,

  /// Gets or sets the instance number of SAP NetWeaver.
  final pulumi.Input<String?>? sapInstanceNr,

  /// Sets the SAP password.
  final pulumi.Input<String?>? sapPassword,

  /// Gets or sets the key vault URI to secret with the SAP password.
  final pulumi.Input<String?>? sapPasswordUri,

  /// Gets or sets the SAP HTTP port number.
  final pulumi.Input<String?>? sapPortNumber,

  /// Gets or sets the SAP System Identifier
  final pulumi.Input<String?>? sapSid,

  /// Gets or sets the SAP user name.
  final pulumi.Input<String?>? sapUsername,

  /// Gets or sets the blob URI to SSL certificate for the SAP system.
  final pulumi.Input<String?>? sslCertificateUri,

  /// Gets or sets certificate preference if secure communication is enabled.
  final pulumi.Input<String?>? sslPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providerType': providerType,
      'sapClientId': ?sapClientId,
      'sapHostFileEntries': ?sapHostFileEntries,
      'sapHostname': ?sapHostname,
      'sapInstanceNr': ?sapInstanceNr,
      'sapPassword': ?sapPassword,
      'sapPasswordUri': ?sapPasswordUri,
      'sapPortNumber': ?sapPortNumber,
      'sapSid': ?sapSid,
      'sapUsername': ?sapUsername,
      'sslCertificateUri': ?sslCertificateUri,
      'sslPreference': ?sslPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      sapClientId: pulumi.decodeOptionalInput(
        map['sapClientId'],
        pulumi.decodeString,
      ),
      sapHostFileEntries: pulumi.decodeOptionalInput(
        map['sapHostFileEntries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sapHostname: pulumi.decodeOptionalInput(
        map['sapHostname'],
        pulumi.decodeString,
      ),
      sapInstanceNr: pulumi.decodeOptionalInput(
        map['sapInstanceNr'],
        pulumi.decodeString,
      ),
      sapPassword: pulumi.decodeOptionalInput(
        map['sapPassword'],
        pulumi.decodeString,
      ),
      sapPasswordUri: pulumi.decodeOptionalInput(
        map['sapPasswordUri'],
        pulumi.decodeString,
      ),
      sapPortNumber: pulumi.decodeOptionalInput(
        map['sapPortNumber'],
        pulumi.decodeString,
      ),
      sapSid: pulumi.decodeOptionalInput(map['sapSid'], pulumi.decodeString),
      sapUsername: pulumi.decodeOptionalInput(
        map['sapUsername'],
        pulumi.decodeString,
      ),
      sslCertificateUri: pulumi.decodeOptionalInput(
        map['sslCertificateUri'],
        pulumi.decodeString,
      ),
      sslPreference: pulumi.decodeOptionalInput(
        map['sslPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
