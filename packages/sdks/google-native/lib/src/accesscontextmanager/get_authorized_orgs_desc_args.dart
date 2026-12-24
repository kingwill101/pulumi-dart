// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accesscontextmanager_v1_get_authorized_orgs_desc_args_doc}
/// Arguments for getAuthorizedOrgsDesc.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1_get_authorized_orgs_desc_args_doc}
class const GetAuthorizedOrgsDescArgs({
  required final pulumi.Input<String> accessPolicyId,
  required final pulumi.Input<String> authorizedOrgsDescId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyId': accessPolicyId,
      'authorizedOrgsDescId': authorizedOrgsDescId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
      authorizedOrgsDescId: pulumi.decodeInput(
        map['authorizedOrgsDescId'],
        pulumi.decodeString,
      ),
    );
  }
}
