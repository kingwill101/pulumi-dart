// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_alloydb_settings_initial_user.dart';
import 'connection_profile_alloydb_settings_primary_instance_settings.dart';

class const ConnectionProfileAlloydbSettings({
  /// Required. Input only. Initial user to setup during cluster creation.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionProfileAlloydbSettingsInitialUser>
  initialUser,

  /// Labels for the AlloyDB cluster created by DMS.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Settings for the cluster's primary instance
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileAlloydbSettingsPrimaryInstanceSettings?>?
  primaryInstanceSettings,

  /// Required. The resource link for the VPC network in which cluster resources are created and from which they are accessible via Private IP. The network must belong to the same project as the cluster.
  /// It is specified in the form: 'projects/{project_number}/global/networks/{network_id}'. This is required to create a cluster.
  required final pulumi.Input<String> vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialUser':
          pulumi.Input.mapInputValue<
            ConnectionProfileAlloydbSettingsInitialUser,
            Map<String, dynamic>
          >(initialUser, (value) => value.toMap()),
      'labels': ?labels,
      'primaryInstanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileAlloydbSettingsPrimaryInstanceSettings,
            Map<String, dynamic>
          >(primaryInstanceSettings, (value) => value.toMap()),
      'vpcNetwork': vpcNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialUser: pulumi.decodeObjectInput(
        map['initialUser'],
        ConnectionProfileAlloydbSettingsInitialUser.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      primaryInstanceSettings: pulumi.decodeOptionalObjectInput(
        map['primaryInstanceSettings'],
        ConnectionProfileAlloydbSettingsPrimaryInstanceSettings.fromMap,
      ),
      vpcNetwork: pulumi.decodeInput(map['vpcNetwork'], pulumi.decodeString),
    );
  }
}
