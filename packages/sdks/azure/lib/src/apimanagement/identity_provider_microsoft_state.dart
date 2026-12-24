// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IdentityProviderMicrosoft resources.
class const IdentityProviderMicrosoftState({
  /// The Name of the API Management Service where this Microsoft Identity Provider should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// Client Id of the Azure AD Application.
  final pulumi.Input<String?>? clientId,

  /// Client secret of the Azure AD Application.
  final pulumi.Input<String?>? clientSecret,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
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
    );
  }
}
