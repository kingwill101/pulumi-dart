// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datastore Service Principal secrets.
class const ServicePrincipalDatastoreSecrets({
  /// Service principal secret.
  final pulumi.Input<String?>? clientSecret,

  /// Enum to determine the datastore secrets type.
  /// Expected value is 'ServicePrincipal'.
  required final pulumi.Input<String> secretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecret': ?clientSecret,
      'secretsType': secretsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      secretsType: pulumi.decodeInput(map['secretsType'], pulumi.decodeString),
    );
  }
}
