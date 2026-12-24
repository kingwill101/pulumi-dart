// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_suppression_list_args_doc}
/// The set of arguments for SuppressionList.
/// {@endtemplate}
/// {@macro pulumi_communication_suppression_list_args_doc}
class const SuppressionListArgs({
  /// The name of the Domains resource.
  required final pulumi.Input<String> domainName,

  /// The name of the EmailService resource.
  required final pulumi.Input<String> emailServiceName,

  /// The name of the suppression list. This value must match one of the valid sender usernames of the sending domain.
  final pulumi.Input<String?>? listName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the suppression list.
  final pulumi.Input<String?>? suppressionListName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'emailServiceName': emailServiceName,
      'listName': ?listName,
      'resourceGroupName': resourceGroupName,
      'suppressionListName': ?suppressionListName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      emailServiceName: pulumi.decodeInput(
        map['emailServiceName'],
        pulumi.decodeString,
      ),
      listName: pulumi.decodeOptionalInput(
        map['listName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      suppressionListName: pulumi.decodeOptionalInput(
        map['suppressionListName'],
        pulumi.decodeString,
      ),
    );
  }
}
