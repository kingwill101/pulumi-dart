// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'issue_properties.dart';

/// {@template pulumi_alertsmanagement_issue_args_doc}
/// The set of arguments for Issue.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_issue_args_doc}
class const IssueArgs({
  /// The name of the IssueResource
  final pulumi.Input<String?>? issueName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<IssueProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issueName': ?issueName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            IssueProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueName: pulumi.decodeOptionalInput(
        map['issueName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        IssueProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
