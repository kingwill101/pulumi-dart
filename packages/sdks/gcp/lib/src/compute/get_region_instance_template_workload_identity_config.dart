// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceTemplateWorkloadIdentityConfig({
  /// Identity SPIFFE id.
  required final pulumi.Input<String> identity,

  /// Specifies whether identity certificates are enabled.
  required final pulumi.Input<bool> identityCertificateEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'identityCertificateEnabled': identityCertificateEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      identityCertificateEnabled: pulumi.decodeInput(
        map['identityCertificateEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
