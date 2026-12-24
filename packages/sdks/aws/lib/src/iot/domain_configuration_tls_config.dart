// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainConfigurationTlsConfig({
  /// The security policy for a domain configuration.
  final pulumi.Input<String?>? securityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'securityPolicy': ?securityPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityPolicy: pulumi.decodeOptionalInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
