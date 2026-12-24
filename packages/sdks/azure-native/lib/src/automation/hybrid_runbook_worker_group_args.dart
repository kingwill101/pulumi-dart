// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_as_credential_association_property.dart';

/// {@template pulumi_automation_hybrid_runbook_worker_group_args_doc}
/// The set of arguments for HybridRunbookWorkerGroup.
/// {@endtemplate}
/// {@macro pulumi_automation_hybrid_runbook_worker_group_args_doc}
class const HybridRunbookWorkerGroupArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Sets the credential of a worker group.
  final pulumi.Input<RunAsCredentialAssociationProperty?>? credential,

  /// The hybrid runbook worker group name
  final pulumi.Input<String?>? hybridRunbookWorkerGroupName,

  /// Gets or sets the name of the resource.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            RunAsCredentialAssociationProperty,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'hybridRunbookWorkerGroupName': ?hybridRunbookWorkerGroupName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        RunAsCredentialAssociationProperty.fromMap,
      ),
      hybridRunbookWorkerGroupName: pulumi.decodeOptionalInput(
        map['hybridRunbookWorkerGroupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
