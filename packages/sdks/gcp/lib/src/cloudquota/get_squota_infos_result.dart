// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_squota_infos_quota_info.dart';

/// Result data returned by getSQuotaInfos.
class const GetSQuotaInfosResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parent,

  /// (Output) The list of QuotaInfo.
  final List<GetSQuotaInfosQuotaInfo>? quotaInfos,
  final String? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'parent': ?parent,
      'quotaInfos': ?switch (quotaInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSQuotaInfosQuotaInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      quotaInfos: pulumi.decodeOptional(
        map['quotaInfos'],
        (value) =>
            pulumi.decodeObjectList(value, GetSQuotaInfosQuotaInfo.fromMap),
      ),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
    );
  }
}
