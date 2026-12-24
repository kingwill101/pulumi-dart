// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TokenAuthConfiguration({
  /// The authentication scheme.
  final pulumi.Input<dynamic>? authenticationScheme,

  /// Whether certification authentication fallback is disabled.
  final pulumi.Input<bool?>? disableCertificateAuthenticationFallback,

  /// The signed request scope.
  final pulumi.Input<dynamic>? signedRequestScope,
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
        (value) => value,
      ),
      disableCertificateAuthenticationFallback: pulumi.decodeOptionalInput(
        map['disableCertificateAuthenticationFallback'],
        pulumi.decodeBool,
      ),
      signedRequestScope: pulumi.decodeOptionalInput(
        map['signedRequestScope'],
        (value) => value,
      ),
    );
  }
}
