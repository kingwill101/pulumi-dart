// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_login_response.dart';
import 'azure_active_directory_registration_response.dart';
import 'azure_active_directory_validation_response.dart';

/// The configuration settings of the Azure Active directory provider.
class const AzureActiveDirectoryResponse({
  /// &lt;code&gt;false&lt;/code&gt; if the Azure Active Directory provider should not be enabled despite the set registration; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// Gets a value indicating whether the Azure AD configuration was auto-provisioned using 1st party tooling.
  /// This is an internal flag primarily intended to support the Azure Management Portal. Users should not
  /// read or write to this property.
  final pulumi.Input<bool?>? isAutoProvisioned,

  /// The configuration settings of the Azure Active Directory login flow.
  final pulumi.Input<AzureActiveDirectoryLoginResponse?>? login,

  /// The configuration settings of the Azure Active Directory app registration.
  final pulumi.Input<AzureActiveDirectoryRegistrationResponse?>? registration,

  /// The configuration settings of the Azure Active Directory token validation flow.
  final pulumi.Input<AzureActiveDirectoryValidationResponse?>? validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'isAutoProvisioned': ?isAutoProvisioned,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectoryLoginResponse,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectoryRegistrationResponse,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectoryValidationResponse,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      isAutoProvisioned: pulumi.decodeOptionalInput(
        map['isAutoProvisioned'],
        pulumi.decodeBool,
      ),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        AzureActiveDirectoryLoginResponse.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        AzureActiveDirectoryRegistrationResponse.fromMap,
      ),
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        AzureActiveDirectoryValidationResponse.fromMap,
      ),
    );
  }
}
