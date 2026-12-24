// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';

/// Open Data Protocol (OData) linked service.
class const ODataLinkedServiceResponse({
  /// Specify the resource you are requesting authorization to use Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? aadResourceId,

  /// Specify the credential type (key or cert) is used for service principal.
  final pulumi.Input<String?>? aadServicePrincipalCredentialType,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The additional HTTP headers in the request to RESTful API used for authorization. Type: key value pairs (value should be string type).
  final pulumi.Input<dynamic>? authHeaders,

  /// Type of authentication used to connect to the OData service.
  final pulumi.Input<String?>? authenticationType,

  /// Indicates the azure cloud type of the service principle auth. Allowed values are AzurePublic, AzureChina, AzureUsGovernment, AzureGermany. Default value is the data factory regions’ cloud type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureCloudType,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Password of the OData service.
  final pulumi.Input<dynamic>? password,

  /// Specify the base64 encoded certificate of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCert,

  /// Specify the password of your certificate if your certificate has a password and you are using AadServicePrincipal authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalEmbeddedCertPassword,

  /// Specify the application id of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// Specify the secret of your application registered in Azure Active Directory. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// Specify the tenant information (domain name or tenant ID) under which your application resides. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tenant,

  /// Type of linked service.
  /// Expected value is 'OData'.
  required final pulumi.Input<String> type,

  /// The URL of the OData service endpoint. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// User name of the OData service. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userName,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadResourceId': ?aadResourceId,
      'aadServicePrincipalCredentialType': ?aadServicePrincipalCredentialType,
      'annotations': ?annotations,
      'authHeaders': ?authHeaders,
      'authenticationType': ?authenticationType,
      'azureCloudType': ?azureCloudType,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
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
      'servicePrincipalEmbeddedCert': ?servicePrincipalEmbeddedCert,
      'servicePrincipalEmbeddedCertPassword':
          ?servicePrincipalEmbeddedCertPassword,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
      'type': type,
      'url': url,
      'userName': ?userName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadResourceId: pulumi.decodeOptionalInput(
        map['aadResourceId'],
        (value) => value,
      ),
      aadServicePrincipalCredentialType: pulumi.decodeOptionalInput(
        map['aadServicePrincipalCredentialType'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authHeaders: pulumi.decodeOptionalInput(
        map['authHeaders'],
        (value) => value,
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      azureCloudType: pulumi.decodeOptionalInput(
        map['azureCloudType'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      servicePrincipalEmbeddedCert: pulumi.decodeOptionalInput(
        map['servicePrincipalEmbeddedCert'],
        (value) => value,
      ),
      servicePrincipalEmbeddedCertPassword: pulumi.decodeOptionalInput(
        map['servicePrincipalEmbeddedCertPassword'],
        (value) => value,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userName: pulumi.decodeOptionalInput(map['userName'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
