// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a domain controller in the AD domain.
class const ActiveDirectoryDomainControllerResponse({
  /// Fully-qualified domain name of a domain controller in the AD domain.
  required final pulumi.Input<String> hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostname': hostname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
    );
  }
}
