// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service principal metadata.
class const ServicePrincipal({
  /// Expiration time of service principal credentials.
  final pulumi.Input<String?>? credentialsExpireOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentialsExpireOn': ?credentialsExpireOn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsExpireOn: pulumi.decodeOptionalInput(
        map['credentialsExpireOn'],
        pulumi.decodeString,
      ),
    );
  }
}
