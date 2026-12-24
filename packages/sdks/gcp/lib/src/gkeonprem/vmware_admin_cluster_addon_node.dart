// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_addon_node_auto_resize_config.dart';

class const VmwareAdminClusterAddonNode({
  /// Specifies auto resize config.
  /// Structure is documented below.
  final pulumi.Input<VmwareAdminClusterAddonNodeAutoResizeConfig?>?
  autoResizeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResizeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterAddonNodeAutoResizeConfig,
            Map<String, dynamic>
          >(autoResizeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResizeConfig: pulumi.decodeOptionalObjectInput(
        map['autoResizeConfig'],
        VmwareAdminClusterAddonNodeAutoResizeConfig.fromMap,
      ),
    );
  }
}
