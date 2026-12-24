// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_graph_get_services_account_get_services_account_args_doc}
/// Arguments for getServicesAccount.
/// {@endtemplate}
/// {@macro pulumi_graph_get_services_account_get_services_account_args_doc}
class const GetServicesAccountArgs({
  /// The name of the Graph Services Account.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Graph Services Account exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
