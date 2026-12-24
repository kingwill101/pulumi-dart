// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container App Ingress configuration.
class const JavaComponentIngressResponse({
  /// Hostname of the Java Component endpoint
  required final pulumi.Input<String> fqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fqdn': fqdn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString));
  }
}
