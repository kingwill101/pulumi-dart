// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_origin_cloud_region_get_origin_cloud_region_args_doc}
/// Arguments for getOriginCloudRegion.
/// {@endtemplate}
/// {@macro pulumi_index_get_origin_cloud_region_get_origin_cloud_region_args_doc}
class const GetOriginCloudRegionArgs({
  required final pulumi.Input<String> originIp,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'originIp': originIp, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originIp: pulumi.decodeInput(map['originIp'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
