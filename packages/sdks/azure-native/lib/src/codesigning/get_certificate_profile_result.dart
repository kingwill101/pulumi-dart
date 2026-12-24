// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCertificateProfile.
class GetCertificateProfileResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// List of renewed certificates.
  final List<CertificateResponse>? certificates;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Identity validation id used for the certificate subject name.
  final String? identityValidationId;

  /// Whether to include L in the certificate subject name. Applicable only for private trust, private trust ci profile types
  final bool? includeCity;

  /// Whether to include C in the certificate subject name. Applicable only for private trust, private trust ci profile types
  final bool? includeCountry;

  /// Whether to include PC in the certificate subject name.
  final bool? includePostalCode;

  /// Whether to include S in the certificate subject name. Applicable only for private trust, private trust ci profile types
  final bool? includeState;

  /// Whether to include STREET in the certificate subject name.
  final bool? includeStreetAddress;

  /// The name of the resource
  final String? name;

  /// Profile type of the certificate.
  final String? profileType;

  /// Status of the current operation on certificate profile.
  final String? provisioningState;

  /// Status of the certificate profile.
  final String? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetCertificateProfileResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [certificates] List of renewed certificates.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identityValidationId] Identity validation id used for the certificate subject name.
  /// [includeCity] Whether to include L in the certificate subject name. Applicable only for private trust, private trust ci profile types
  /// [includeCountry] Whether to include C in the certificate subject name. Applicable only for private trust, private trust ci profile types
  /// [includePostalCode] Whether to include PC in the certificate subject name.
  /// [includeState] Whether to include S in the certificate subject name. Applicable only for private trust, private trust ci profile types
  /// [includeStreetAddress] Whether to include STREET in the certificate subject name.
  /// [name] The name of the resource
  /// [profileType] Profile type of the certificate.
  /// [provisioningState] Status of the current operation on certificate profile.
  /// [status] Status of the certificate profile.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.certificates,
    this.id,
    this.identityValidationId,
    bool? includeCity,
    bool? includeCountry,
    bool? includePostalCode,
    bool? includeState,
    bool? includeStreetAddress,
    this.name,
    this.profileType,
    this.provisioningState,
    this.status,
    this.systemData,
    this.type,
  }) : includeCity = includeCity ?? false,
       includeCountry = includeCountry ?? false,
       includePostalCode = includePostalCode ?? false,
       includeState = includeState ?? false,
       includeStreetAddress = includeStreetAddress ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CertificateResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identityValidationId': ?identityValidationId,
      'includeCity': ?includeCity,
      'includeCountry': ?includeCountry,
      'includePostalCode': ?includePostalCode,
      'includeState': ?includeState,
      'includeStreetAddress': ?includeStreetAddress,
      'name': ?name,
      'profileType': ?profileType,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeObjectList(value, CertificateResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityValidationId: pulumi.decodeOptional(
        map['identityValidationId'],
        pulumi.decodeString,
      ),
      includeCity: pulumi.decodeOptional(map['includeCity'], pulumi.decodeBool),
      includeCountry: pulumi.decodeOptional(
        map['includeCountry'],
        pulumi.decodeBool,
      ),
      includePostalCode: pulumi.decodeOptional(
        map['includePostalCode'],
        pulumi.decodeBool,
      ),
      includeState: pulumi.decodeOptional(
        map['includeState'],
        pulumi.decodeBool,
      ),
      includeStreetAddress: pulumi.decodeOptional(
        map['includeStreetAddress'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileType: pulumi.decodeOptional(
        map['profileType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
