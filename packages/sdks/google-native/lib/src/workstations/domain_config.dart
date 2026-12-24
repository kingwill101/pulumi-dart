// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for a custom domain.
class const DomainConfig({
  /// Immutable. Domain used by Workstations for HTTP ingress.
  final pulumi.Input<String?>? domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': ?domain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
    );
  }
}
