// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A group of edu domains scoped to an Entra tenant.
class const DomainGroup({
  /// The edu domain names in this group.
  required final pulumi.Input<List<String>> domainNames,

  /// The Entra tenant ID that owns these domains. Defaults to the caller's tenant if omitted.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domainNames': domainNames, 'tenantId': ?tenantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNames: pulumi.decodeInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
