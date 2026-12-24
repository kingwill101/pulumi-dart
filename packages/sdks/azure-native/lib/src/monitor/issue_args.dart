// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'issue_properties.dart';

/// {@template pulumi_monitor_issue_args_doc}
/// The set of arguments for Issue.
/// {@endtemplate}
/// {@macro pulumi_monitor_issue_args_doc}
class const IssueArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  required final pulumi.Input<String> azureMonitorWorkspaceName,

  /// The name of the IssueResource
  final pulumi.Input<String?>? issueName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<IssueProperties?>? properties,

  /// Related resource or alert that is to be added to the issue (default: empty - the issue will be created without any related resources or alerts)
  final pulumi.Input<String?>? related,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Whether to automatically start an investigation once the issue is created (default: false)
  final pulumi.Input<bool?>? startInvestigation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': azureMonitorWorkspaceName,
      'issueName': ?issueName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            IssueProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'related': ?related,
      'resourceGroupName': resourceGroupName,
      'startInvestigation': ?startInvestigation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      issueName: pulumi.decodeOptionalInput(
        map['issueName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        IssueProperties.fromMap,
      ),
      related: pulumi.decodeOptionalInput(map['related'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startInvestigation: pulumi.decodeOptionalInput(
        map['startInvestigation'],
        pulumi.decodeBool,
      ),
    );
  }
}
