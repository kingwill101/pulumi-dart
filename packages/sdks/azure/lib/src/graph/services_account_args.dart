// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_graph_services_account_services_account_args_doc}
/// The set of arguments for ServicesAccount.
/// {@endtemplate}
/// {@macro pulumi_graph_services_account_services_account_args_doc}
class const ServicesAccountArgs({
  /// Customer owned application ID. Changing this forces a new Account to be created.
  required final pulumi.Input<String> applicationId,

  /// Specifies the name of this Account. Changing this forces a new Account to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group within which this Account should exist. Changing this forces a new Account to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Account.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
