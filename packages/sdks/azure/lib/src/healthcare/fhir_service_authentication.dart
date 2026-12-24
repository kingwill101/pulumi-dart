// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FhirServiceAuthentication({
  /// The intended audience to receive authentication tokens for the service.
  required final pulumi.Input<String> audience,

  /// The Azure Active Directory (tenant) that serves as the authentication authority to access the service. The default authority is the Directory defined in the authentication scheme in use when running Terraform.
  /// Authority must be registered to Azure AD and in the following format: &lt;https://{Azure-AD-endpoint}/{tenant-id&gt;}.
  required final pulumi.Input<String> authority,

  /// Whether smart proxy is enabled.
  final pulumi.Input<bool?>? smartProxyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': audience,
      'authority': authority,
      'smartProxyEnabled': ?smartProxyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      authority: pulumi.decodeInput(map['authority'], pulumi.decodeString),
      smartProxyEnabled: pulumi.decodeOptionalInput(
        map['smartProxyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
