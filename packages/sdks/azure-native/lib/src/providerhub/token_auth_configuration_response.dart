// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TokenAuthConfigurationResponse({
  /// The authentication scheme.
  final pulumi.Input<String?>? authenticationScheme,

  /// Whether certification authentication fallback is disabled.
  final pulumi.Input<bool?>? disableCertificateAuthenticationFallback,

  /// The signed request scope.
  final pulumi.Input<String?>? signedRequestScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationScheme': ?authenticationScheme,
      'disableCertificateAuthenticationFallback':
          ?disableCertificateAuthenticationFallback,
      'signedRequestScope': ?signedRequestScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationScheme: pulumi.decodeOptionalInput(
        map['authenticationScheme'],
        pulumi.decodeString,
      ),
      disableCertificateAuthenticationFallback: pulumi.decodeOptionalInput(
        map['disableCertificateAuthenticationFallback'],
        pulumi.decodeBool,
      ),
      signedRequestScope: pulumi.decodeOptionalInput(
        map['signedRequestScope'],
        pulumi.decodeString,
      ),
    );
  }
}
