// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IdentityProviderAad resources.
class const IdentityProviderAadState({
  /// List of allowed AAD Tenants.
  final pulumi.Input<List<String>?>? allowedTenants,

  /// The Name of the API Management Service where this AAD Identity Provider should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// Client Id of the Application in the AAD Identity Provider.
  final pulumi.Input<String?>? clientId,

  /// The client library to be used in the AAD Identity Provider.
  final pulumi.Input<String?>? clientLibrary,

  /// Client secret of the Application in the AAD Identity Provider.
  final pulumi.Input<String?>? clientSecret,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The AAD Tenant to use instead of Common when logging into Active Directory.
  final pulumi.Input<String?>? signinTenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedTenants': ?allowedTenants,
      'apiManagementName': ?apiManagementName,
      'clientId': ?clientId,
      'clientLibrary': ?clientLibrary,
      'clientSecret': ?clientSecret,
      'resourceGroupName': ?resourceGroupName,
      'signinTenant': ?signinTenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedTenants: pulumi.decodeOptionalInput(
        map['allowedTenants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientLibrary: pulumi.decodeOptionalInput(
        map['clientLibrary'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signinTenant: pulumi.decodeOptionalInput(
        map['signinTenant'],
        pulumi.decodeString,
      ),
    );
  }
}
