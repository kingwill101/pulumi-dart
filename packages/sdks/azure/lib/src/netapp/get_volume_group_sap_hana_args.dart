// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_volume_group_sap_hana_get_volume_group_sap_hana_args_doc}
/// Arguments for getVolumeGroupSapHana.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_volume_group_sap_hana_get_volume_group_sap_hana_args_doc}
class const GetVolumeGroupSapHanaArgs({
  /// Name of the account where the application volume group belong to.
  required final pulumi.Input<String> accountName,

  /// The name of this Application Volume Group for SAP HANA application.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Application Volume Group exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
