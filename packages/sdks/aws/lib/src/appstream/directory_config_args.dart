// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_config_certificate_based_auth_properties.dart';
import 'directory_config_service_account_credentials.dart';

/// {@template pulumi_appstream_directory_config_directory_config_args_doc}
/// The set of arguments for DirectoryConfig.
/// {@endtemplate}
/// {@macro pulumi_appstream_directory_config_directory_config_args_doc}
class const DirectoryConfigArgs({
  /// Configuration block for the certificate-based authentication properties used to authenticate SAML 2.0 Identity Provider (IdP) user identities to Active Directory domain-joined streaming instances. See `certificateBasedAuthProperties` below.
  final pulumi.Input<DirectoryConfigCertificateBasedAuthProperties?>?
  certificateBasedAuthProperties,

  /// Fully qualified name of the directory.
  required final pulumi.Input<String> directoryName,

  /// Distinguished names of the organizational units for computer accounts.
  required final pulumi.Input<List<String>>
  organizationalUnitDistinguishedNames,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the name of the directory and organizational unit (OU) to use to join the directory config to a Microsoft Active Directory domain. See `serviceAccountCredentials` below.
  required final pulumi.Input<DirectoryConfigServiceAccountCredentials>
  serviceAccountCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBasedAuthProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryConfigCertificateBasedAuthProperties,
            Map<String, dynamic>
          >(certificateBasedAuthProperties, (value) => value.toMap()),
      'directoryName': directoryName,
      'organizationalUnitDistinguishedNames':
          organizationalUnitDistinguishedNames,
      'region': ?region,
      'serviceAccountCredentials':
          pulumi.Input.mapInputValue<
            DirectoryConfigServiceAccountCredentials,
            Map<String, dynamic>
          >(serviceAccountCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBasedAuthProperties: pulumi.decodeOptionalObjectInput(
        map['certificateBasedAuthProperties'],
        DirectoryConfigCertificateBasedAuthProperties.fromMap,
      ),
      directoryName: pulumi.decodeInput(
        map['directoryName'],
        pulumi.decodeString,
      ),
      organizationalUnitDistinguishedNames: pulumi.decodeInput(
        map['organizationalUnitDistinguishedNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceAccountCredentials: pulumi.decodeObjectInput(
        map['serviceAccountCredentials'],
        DirectoryConfigServiceAccountCredentials.fromMap,
      ),
    );
  }
}
