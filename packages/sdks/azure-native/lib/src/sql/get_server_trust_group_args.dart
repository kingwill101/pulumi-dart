// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_server_trust_group_args_doc}
/// Arguments for getServerTrustGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_get_server_trust_group_args_doc}
class const GetServerTrustGroupArgs({
  /// The name of the region where the resource is located.
  required final pulumi.Input<String> locationName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server trust group.
  required final pulumi.Input<String> serverTrustGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationName': locationName,
      'resourceGroupName': resourceGroupName,
      'serverTrustGroupName': serverTrustGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverTrustGroupName: pulumi.decodeInput(
        map['serverTrustGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
