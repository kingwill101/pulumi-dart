// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_codesigning_certificate_profile_args_doc}
/// The set of arguments for CertificateProfile.
/// {@endtemplate}
/// {@macro pulumi_codesigning_certificate_profile_args_doc}
class CertificateProfileArgs {
  /// Artifact Signing account name.
  final pulumi.Input<String> accountName;

  /// Identity validation id used for the certificate subject name.
  final pulumi.Input<String> identityValidationId;

  /// Whether to include L in the certificate subject name. Applicable only for private trust, private trust ci profile types
  final pulumi.Input<bool?>? includeCity;

  /// Whether to include C in the certificate subject name. Applicable only for private trust, private trust ci profile types
  final pulumi.Input<bool?>? includeCountry;

  /// Whether to include PC in the certificate subject name.
  final pulumi.Input<bool?>? includePostalCode;

  /// Whether to include S in the certificate subject name. Applicable only for private trust, private trust ci profile types
  final pulumi.Input<bool?>? includeState;

  /// Whether to include STREET in the certificate subject name.
  final pulumi.Input<bool?>? includeStreetAddress;

  /// Certificate profile name.
  final pulumi.Input<String?>? profileName;

  /// Profile type of the certificate.
  final pulumi.Input<dynamic> profileType;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Creates a new [CertificateProfileArgs].
  /// [accountName] Artifact Signing account name.
  /// [identityValidationId] Identity validation id used for the certificate subject name.
  /// [includeCity] Whether to include L in the certificate subject name. Applicable only for private trust, private trust ci profile types
  /// [includeCountry] Whether to include C in the certificate subject name. Applicable only for private trust, private trust ci profile types
  /// [includePostalCode] Whether to include PC in the certificate subject name.
  /// [includeState] Whether to include S in the certificate subject name. Applicable only for private trust, private trust ci profile types
  /// [includeStreetAddress] Whether to include STREET in the certificate subject name.
  /// [profileName] Certificate profile name.
  /// [profileType] Profile type of the certificate.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  new({
    required this.accountName,
    required this.identityValidationId,
    pulumi.Input<bool?>? includeCity,
    pulumi.Input<bool?>? includeCountry,
    pulumi.Input<bool?>? includePostalCode,
    pulumi.Input<bool?>? includeState,
    pulumi.Input<bool?>? includeStreetAddress,
    this.profileName,
    required this.profileType,
    required this.resourceGroupName,
  }) : includeCity = includeCity ?? pulumi.Input.fromValue(false),
       includeCountry = includeCountry ?? pulumi.Input.fromValue(false),
       includePostalCode = includePostalCode ?? pulumi.Input.fromValue(false),
       includeState = includeState ?? pulumi.Input.fromValue(false),
       includeStreetAddress =
           includeStreetAddress ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'identityValidationId': identityValidationId,
      'includeCity': ?includeCity,
      'includeCountry': ?includeCountry,
      'includePostalCode': ?includePostalCode,
      'includeState': ?includeState,
      'includeStreetAddress': ?includeStreetAddress,
      'profileName': ?profileName,
      'profileType': profileType,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      identityValidationId: pulumi.decodeInput(
        map['identityValidationId'],
        pulumi.decodeString,
      ),
      includeCity: pulumi.decodeOptionalInput(
        map['includeCity'],
        pulumi.decodeBool,
      ),
      includeCountry: pulumi.decodeOptionalInput(
        map['includeCountry'],
        pulumi.decodeBool,
      ),
      includePostalCode: pulumi.decodeOptionalInput(
        map['includePostalCode'],
        pulumi.decodeBool,
      ),
      includeState: pulumi.decodeOptionalInput(
        map['includeState'],
        pulumi.decodeBool,
      ),
      includeStreetAddress: pulumi.decodeOptionalInput(
        map['includeStreetAddress'],
        pulumi.decodeBool,
      ),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      profileType: pulumi.decodeInput(map['profileType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
