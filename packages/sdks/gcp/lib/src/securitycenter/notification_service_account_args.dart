// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_notification_service_account_notification_service_account_args_doc}
/// The set of arguments for NotificationServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_notification_service_account_notification_service_account_args_doc}
class const NotificationServiceAccountArgs({
  /// The organization ID for which the service account should be generated. Exactly one of `organization` or `project` must be specified.
  final pulumi.Input<String?>? organization,

  /// The project ID or number for which the service account should be generated. Exactly one of `organization` or `project` must be specified. If omitted and `organization` is not specified, it defaults to the provider project.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organization': ?organization,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
