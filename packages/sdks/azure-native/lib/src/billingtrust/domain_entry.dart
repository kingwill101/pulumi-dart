// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A domain entry within an education qualification rule. `domainNames` and `tenantId` are supplied on creation; `state` and `error` are returned by the service.
class const DomainEntry({
  /// Domain names associated with a tenant.
  required final pulumi.Input<List<String>> domainNames,

  /// The Microsoft Entra tenant ID owning these domains. Defaults to the calling user's tenant when omitted.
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
