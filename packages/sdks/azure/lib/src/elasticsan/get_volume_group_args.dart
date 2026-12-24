// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticsan_get_volume_group_get_volume_group_args_doc}
/// Arguments for getVolumeGroup.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_get_volume_group_get_volume_group_args_doc}
class const GetVolumeGroupArgs({
  /// The Elastic SAN ID within which the Elastic SAN Volume Group exists.
  required final pulumi.Input<String> elasticSanId,

  /// The name of the Elastic SAN Volume Group.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'elasticSanId': elasticSanId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanId: pulumi.decodeInput(
        map['elasticSanId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
