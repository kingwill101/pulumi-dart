// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_iampolicy_audit_config.dart';
import 'get_iampolicy_binding.dart';

/// Result data returned by getIAMPolicy.
class const GetIAMPolicyResult({
  final List<GetIAMPolicyAuditConfig>? auditConfigs,
  final List<GetIAMPolicyBinding>? bindings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The above bindings serialized in a format suitable for
  /// referencing from a resource that supports IAM.
  final String? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditConfigs': ?switch (auditConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetIAMPolicyAuditConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'bindings': ?switch (bindings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetIAMPolicyBinding, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditConfigs: pulumi.decodeOptional(
        map['auditConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetIAMPolicyAuditConfig.fromMap),
      ),
      bindings: pulumi.decodeOptional(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, GetIAMPolicyBinding.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
    );
  }
}
