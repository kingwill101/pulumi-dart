// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudquota_get_squota_info_get_squota_info_args_doc}
/// Arguments for getSQuotaInfo.
/// {@endtemplate}
/// {@macro pulumi_cloudquota_get_squota_info_get_squota_info_args_doc}
class const GetSQuotaInfoArgs({
  /// The parent of the quota info. Allowed parents are "projects/[project-id / number]" or "folders/[folder-id / number]" or "organizations/[org-id / number].
  required final pulumi.Input<String> parent,

  /// The id of the quota, which is unique within the service.
  required final pulumi.Input<String> quotaId,

  /// The name of the service in which the quota is defined.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parent': parent,
      'quotaId': quotaId,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      quotaId: pulumi.decodeInput(map['quotaId'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
