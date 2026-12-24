// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom domain of app resource payload.
class const CustomDomainPropertiesResponse({
  /// The app name of domain.
  required final pulumi.Input<String> appName,

  /// The bound certificate name of domain.
  final pulumi.Input<String?>? certName,

  /// Provisioning state of the Domain
  required final pulumi.Input<String> provisioningState,

  /// The thumbprint of bound certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'certName': ?certName,
      'provisioningState': provisioningState,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      certName: pulumi.decodeOptionalInput(
        map['certName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
