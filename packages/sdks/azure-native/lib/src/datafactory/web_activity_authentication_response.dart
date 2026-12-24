// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_reference_response.dart';

/// Web activity authentication properties.
class const WebActivityAuthenticationResponse({
  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// Password for the PFX file or basic authentication / Secret when used for ServicePrincipal
  final pulumi.Input<dynamic>? password,

  /// Base64-encoded contents of a PFX file or Certificate when used for ServicePrincipal
  final pulumi.Input<dynamic>? pfx,

  /// Resource for which Azure Auth token will be requested when using MSI Authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? resource,

  /// Web activity authentication (Basic/ClientCertificate/MSI/ServicePrincipal)
  final pulumi.Input<String?>? type,

  /// TenantId for which Azure Auth token will be requested when using ServicePrincipal Authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userTenant,

  /// Web activity authentication user name for basic authentication or ClientID when used for ServicePrincipal. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'password': ?password,
      'pfx': ?pfx,
      'resource': ?resource,
      'type': ?type,
      'userTenant': ?userTenant,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      pfx: pulumi.decodeOptionalInput(map['pfx'], (value) => value),
      resource: pulumi.decodeOptionalInput(map['resource'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userTenant: pulumi.decodeOptionalInput(
        map['userTenant'],
        (value) => value,
      ),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
    );
  }
}
