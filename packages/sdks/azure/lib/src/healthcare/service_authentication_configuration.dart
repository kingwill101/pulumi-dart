// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAuthenticationConfiguration({
  /// The intended audience to receive authentication tokens for the service. The default value is https://azurehealthcareapis.com
  final pulumi.Input<String?>? audience,

  /// The Azure Active Directory (tenant) that serves as the authentication authority to access the service. The default authority is the Directory defined in the authentication scheme in use when running this provider.
  /// Authority must be registered to Azure AD and in the following format: https://{Azure-AD-endpoint}/{tenant-id}.
  final pulumi.Input<String?>? authority,

  /// (Boolean) Enables the 'SMART on FHIR' option for mobile and web implementations.
  final pulumi.Input<bool?>? smartProxyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'authority': ?authority,
      'smartProxyEnabled': ?smartProxyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      smartProxyEnabled: pulumi.decodeOptionalInput(
        map['smartProxyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
