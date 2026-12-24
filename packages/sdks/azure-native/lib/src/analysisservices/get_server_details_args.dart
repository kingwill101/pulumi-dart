// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_analysisservices_get_server_details_args_doc}
/// Arguments for getServerDetails.
/// {@endtemplate}
/// {@macro pulumi_analysisservices_get_server_details_args_doc}
class const GetServerDetailsArgs({
  /// The name of the Azure Resource group of which a given Analysis Services server is part. This name must be at least 1 character in length, and no more than 90.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Analysis Services server. It must be a minimum of 3 characters, and a maximum of 63.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
