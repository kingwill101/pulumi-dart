// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Active Directory configuration, relevant only for Cloud SQL for SQL Server.
class const SqlActiveDirectoryConfigResponseSqladminV1beta4({
  /// The name of the domain (e.g., mydomain.com).
  required final pulumi.Input<String> domain,

  /// This is always sql#activeDirectoryConfig.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': domain, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
