// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config_configmanagement_config_sync.dart';

class const GetFeatureFleetDefaultMemberConfigConfigmanagement({
  /// ConfigSync configuration for the cluster
  required final pulumi.Input<
    List<GetFeatureFleetDefaultMemberConfigConfigmanagementConfigSync>
  >
  configSyncs,

  /// Set this field to MANAGEMENT_AUTOMATIC to enable Config Sync auto-upgrades, and set this field to MANAGEMENT_MANUAL or MANAGEMENT_UNSPECIFIED to disable Config Sync auto-upgrades. Possible values: ["MANAGEMENT_UNSPECIFIED", "MANAGEMENT_AUTOMATIC", "MANAGEMENT_MANUAL"]
  required final pulumi.Input<String> management,

  /// Version of Config Sync installed
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSyncs':
          pulumi.Input.mapInputValue<
            List<GetFeatureFleetDefaultMemberConfigConfigmanagementConfigSync>,
            List<Map<String, dynamic>>
          >(
            configSyncs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigConfigmanagementConfigSync,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'management': management,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configSyncs: pulumi.decodeInput(
        map['configSyncs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigConfigmanagementConfigSync.fromMap,
        ),
      ),
      management: pulumi.decodeInput(map['management'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
