// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudquota_get_squota_infos_get_squota_infos_args_doc}
/// Arguments for getSQuotaInfos.
/// {@endtemplate}
/// {@macro pulumi_cloudquota_get_squota_infos_get_squota_infos_args_doc}
class const GetSQuotaInfosArgs({
  /// Parent value of QuotaInfo resources. Listing across different resource containers (such as 'projects/-') is not allowed. Allowed parents are "projects/[project-id / number]" or "folders/[folder-id / number]" or "organizations/[org-id / number].
  required final pulumi.Input<String> parent,

  /// The name of the service in which the quotas are defined.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
