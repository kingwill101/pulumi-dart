// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Workload Identity Federation metadata.
class const WorkloadIdentityFederationResponse({
  /// App id of Workload Identity Federation.
  required final pulumi.Input<String> appId,

  /// Id of Workload Identity Federation.
  required final pulumi.Input<String> id,

  /// Issuer of Workload Identity Federation.
  required final pulumi.Input<String> issuer,

  /// Subject of Workload Identity Federation.
  required final pulumi.Input<String> subject,

  /// Tenant id of Workload Identity Federation.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'id': id,
      'issuer': issuer,
      'subject': subject,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
