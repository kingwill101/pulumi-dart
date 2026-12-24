// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_federated_identity_credential_application_federated_identity_credential_args_doc}
/// The set of arguments for ApplicationFederatedIdentityCredential.
/// {@endtemplate}
/// {@macro pulumi_index_application_federated_identity_credential_application_federated_identity_credential_args_doc}
class const ApplicationFederatedIdentityCredentialArgs({
  /// The resource ID of the application for which this federated identity credential should be created. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// List of audiences that can appear in the external token. This specifies what should be accepted in the `aud` claim of incoming tokens.
  required final pulumi.Input<List<String>> audiences,

  /// A description for the federated identity credential.
  final pulumi.Input<String?>? description,

  /// A unique display name for the federated identity credential. Changing this forces a new resource to be created.
  required final pulumi.Input<String> displayName,

  /// The URL of the external identity provider, which must match the issuer claim of the external token being exchanged. The combination of the values of issuer and subject must be unique on the app.
  required final pulumi.Input<String> issuer,

  /// The identifier of the external software workload within the external identity provider. The combination of issuer and subject must be unique on the app.
  required final pulumi.Input<String> subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'audiences': audiences,
      'description': ?description,
      'displayName': displayName,
      'issuer': issuer,
      'subject': subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      audiences: pulumi.decodeInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
    );
  }
}
