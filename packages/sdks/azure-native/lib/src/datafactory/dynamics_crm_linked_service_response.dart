// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';

/// Dynamics CRM linked service.
class const DynamicsCrmLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The authentication type to connect to Dynamics CRM server. 'Office365' for online scenario, 'Ifd' for on-premises with Ifd scenario, 'AADServicePrincipal' for Server-To-Server authentication in online scenario, 'Active Directory' for Dynamics on-premises with IFD. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> authenticationType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// The deployment type of the Dynamics CRM instance. 'Online' for Dynamics CRM Online and 'OnPremisesWithIfd' for Dynamics CRM on-premises with Ifd. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> deploymentType,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The Active Directory domain that will verify user credentials. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? domain,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The host name of the on-premises Dynamics CRM server. The property is required for on-prem and not allowed for online. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? hostName,

  /// The organization name of the Dynamics CRM instance. The property is required for on-prem and required for online when there are more than one Dynamics CRM instances associated with the user. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? organizationName,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Password to access the Dynamics CRM instance.
  final pulumi.Input<dynamic>? password,

  /// The port of on-premises Dynamics CRM server. The property is required for on-prem and not allowed for online. Default is 443. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? port,

  /// The credential of the service principal object in Azure Active Directory. If servicePrincipalCredentialType is 'ServicePrincipalKey', servicePrincipalCredential can be SecureString or AzureKeyVaultSecretReference. If servicePrincipalCredentialType is 'ServicePrincipalCert', servicePrincipalCredential can only be AzureKeyVaultSecretReference.
  final pulumi.Input<dynamic>? servicePrincipalCredential,

  /// The service principal credential type to use in Server-To-Server authentication. 'ServicePrincipalKey' for key/secret, 'ServicePrincipalCert' for certificate. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalCredentialType,

  /// The client ID of the application in Azure Active Directory used for Server-To-Server authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The URL to the Microsoft Dynamics CRM server. The property is required for on-line and not allowed for on-prem. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? serviceUri,

  /// Type of linked service.
  /// Expected value is 'DynamicsCrm'.
  required final pulumi.Input<String> type,

  /// User name to access the Dynamics CRM instance. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authenticationType': authenticationType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'deploymentType': deploymentType,
      'description': ?description,
      'domain': ?domain,
      'encryptedCredential': ?encryptedCredential,
      'hostName': ?hostName,
      'organizationName': ?organizationName,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'password': ?password,
      'port': ?port,
      'servicePrincipalCredential': ?servicePrincipalCredential,
      'servicePrincipalCredentialType': ?servicePrincipalCredentialType,
      'servicePrincipalId': ?servicePrincipalId,
      'serviceUri': ?serviceUri,
      'type': type,
      'username': ?username,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(map['hostName'], (value) => value),
      organizationName: pulumi.decodeOptionalInput(
        map['organizationName'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      servicePrincipalCredential: pulumi.decodeOptionalInput(
        map['servicePrincipalCredential'],
        (value) => value,
      ),
      servicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['servicePrincipalCredentialType'],
        (value) => value,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      serviceUri: pulumi.decodeOptionalInput(
        map['serviceUri'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
