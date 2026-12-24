// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceTemplateWorkloadIdentityConfig({
  /// The Revision's SPIFFE workload identity. Enables provisioning of SPIFFE workload certificates.
  required final pulumi.Input<String> identity,

  /// Controls whether an instance receives a managed workload identity (MWLID) certificate.
  /// Defaults to true when 'identity_type' is 'IDENTITY_TYPE_AGENT_IDENTITY'.
  required final pulumi.Input<bool> identityCertificateEnabled,

  /// The type of identity to use. 'IDENTITY_TYPE_AGENT_IDENTITY' assigns a system-managed agent identity and
  /// is required when the Service's 'functional_type' is 'FUNCTIONAL_TYPE_AGENT'. Once set, this field
  /// cannot be changed or unset. Possible values: ["IDENTITY_TYPE_SERVICE_ACCOUNT", "IDENTITY_TYPE_WORKLOAD_IDENTITY", "IDENTITY_TYPE_AGENT_IDENTITY"]
  required final pulumi.Input<String> identityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'identityCertificateEnabled': identityCertificateEnabled,
      'identityType': identityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      identityCertificateEnabled: pulumi.decodeInput(
        map['identityCertificateEnabled'],
        pulumi.decodeBool,
      ),
      identityType: pulumi.decodeInput(
        map['identityType'],
        pulumi.decodeString,
      ),
    );
  }
}
