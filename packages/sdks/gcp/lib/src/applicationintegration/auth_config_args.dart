// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_client_certificate.dart';
import 'auth_config_decrypted_credential.dart';

/// {@template pulumi_applicationintegration_auth_config_auth_config_args_doc}
/// The set of arguments for AuthConfig.
/// {@endtemplate}
/// {@macro pulumi_applicationintegration_auth_config_auth_config_args_doc}
class const AuthConfigArgs({
  /// Raw client certificate
  /// Structure is documented below.
  final pulumi.Input<AuthConfigClientCertificate?>? clientCertificate,

  /// Raw auth credentials.
  /// Structure is documented below.
  final pulumi.Input<AuthConfigDecryptedCredential?>? decryptedCredential,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the auth config.
  final pulumi.Input<String?>? description,

  /// The name of the auth config.
  required final pulumi.Input<String> displayName,

  /// User can define the time to receive notification after which the auth config becomes invalid. Support up to 30 days. Support granularity in hours.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<List<String>?>? expiryNotificationDurations,

  /// Location in which client needs to be provisioned.
  required final pulumi.Input<String> location,

  /// User provided expiry time to override. For the example of Salesforce, username/password credentials can be valid for 6 months depending on the instance settings.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? overrideValidTime,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The visibility of the auth config.
  /// Possible values are: `PRIVATE`, `CLIENT_VISIBLE`.
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigClientCertificate,
            Map<String, dynamic>
          >(clientCertificate, (value) => value.toMap()),
      'decryptedCredential':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredential,
            Map<String, dynamic>
          >(decryptedCredential, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'expiryNotificationDurations': ?expiryNotificationDurations,
      'location': location,
      'overrideValidTime': ?overrideValidTime,
      'project': ?project,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeOptionalObjectInput(
        map['clientCertificate'],
        AuthConfigClientCertificate.fromMap,
      ),
      decryptedCredential: pulumi.decodeOptionalObjectInput(
        map['decryptedCredential'],
        AuthConfigDecryptedCredential.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      expiryNotificationDurations: pulumi.decodeOptionalInput(
        map['expiryNotificationDurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      overrideValidTime: pulumi.decodeOptionalInput(
        map['overrideValidTime'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
