// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_client_group_args_doc}
/// The set of arguments for ClientGroup.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_client_group_args_doc}
class const ClientGroupArgs({
  /// The client group name.
  final pulumi.Input<String?>? clientGroupName,

  /// Description for the Client Group resource.
  final pulumi.Input<String?>? description,

  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The grouping query for the clients.
  /// Example : attributes.keyName IN ['a', 'b', 'c'].
  final pulumi.Input<String?>? query,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientGroupName': ?clientGroupName,
      'description': ?description,
      'namespaceName': namespaceName,
      'query': ?query,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientGroupName: pulumi.decodeOptionalInput(
        map['clientGroupName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
