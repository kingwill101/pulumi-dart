// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_book_draft.dart';
import 'run_book_job_schedule.dart';
import 'run_book_publish_content_link.dart';

/// {@template pulumi_automation_run_book_run_book_args_doc}
/// The set of arguments for RunBook.
/// {@endtemplate}
/// {@macro pulumi_automation_run_book_run_book_args_doc}
class const RunBookArgs({
  /// The name of the automation account in which the Runbook is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The desired content of the runbook.
  ///
  /// &gt; **Note:** The Azure API requires a `publishContentLink` to be supplied even when specifying your own `content`.
  final pulumi.Input<String?>? content,

  /// A description for the runbook.
  final pulumi.Input<String?>? description,

  /// A `draft` block as defined below.
  final pulumi.Input<RunBookDraft?>? draft,

  /// One or more `jobSchedule` block as defined below.
  ///
  /// &gt; **Note:** AzureRM provides a stand-alone azure.automation.JobSchedule and this inlined `jobSchedule` property to manage the job schedules. At this time you should choose one of them to manage the job schedule resources.
  final pulumi.Input<List<RunBookJobSchedule>?>? jobSchedules,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the activity-level tracing options of the runbook, available only for Graphical runbooks. Possible values are `0` for None, `9` for Basic, and `15` for Detailed. Must turn on Verbose logging in order to see the tracing.
  final pulumi.Input<int?>? logActivityTraceLevel,

  /// Progress log option.
  required final pulumi.Input<bool> logProgress,

  /// Verbose log option.
  required final pulumi.Input<bool> logVerbose,

  /// Specifies the name of the Runbook. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One `publishContentLink` block as defined below.
  final pulumi.Input<RunBookPublishContentLink?>? publishContentLink,

  /// The name of the resource group in which the Runbook is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The type of the runbook - can be either `Graph`, `GraphPowerShell`, `GraphPowerShellWorkflow`, `PowerShellWorkflow`, `PowerShell`, `PowerShell72`, `Python`, `Python3`, `Python2` or `Script`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> runbookType,

  /// The runtime environment name for the runbook.
  ///
  /// &gt; **Note:** The `runbookType` must be set to a value that supports runtime environments, such as `PowerShell` or `Python`.
  final pulumi.Input<String?>? runtimeEnvironmentName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'content': ?content,
      'description': ?description,
      'draft':
          ?pulumi.Input.mapOptionalInputValue<
            RunBookDraft,
            Map<String, dynamic>
          >(draft, (value) => value.toMap()),
      'jobSchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunBookJobSchedule>,
            List<Map<String, dynamic>>
          >(
            jobSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  RunBookJobSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'logActivityTraceLevel': ?logActivityTraceLevel,
      'logProgress': logProgress,
      'logVerbose': logVerbose,
      'name': ?name,
      'publishContentLink':
          ?pulumi.Input.mapOptionalInputValue<
            RunBookPublishContentLink,
            Map<String, dynamic>
          >(publishContentLink, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'runbookType': runbookType,
      'runtimeEnvironmentName': ?runtimeEnvironmentName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      draft: pulumi.decodeOptionalObjectInput(
        map['draft'],
        RunBookDraft.fromMap,
      ),
      jobSchedules: pulumi.decodeOptionalInput(
        map['jobSchedules'],
        (value) => pulumi.decodeObjectList(value, RunBookJobSchedule.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logActivityTraceLevel: pulumi.decodeOptionalInput(
        map['logActivityTraceLevel'],
        pulumi.decodeInt,
      ),
      logProgress: pulumi.decodeInput(map['logProgress'], pulumi.decodeBool),
      logVerbose: pulumi.decodeInput(map['logVerbose'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publishContentLink: pulumi.decodeOptionalObjectInput(
        map['publishContentLink'],
        RunBookPublishContentLink.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runbookType: pulumi.decodeInput(map['runbookType'], pulumi.decodeString),
      runtimeEnvironmentName: pulumi.decodeOptionalInput(
        map['runtimeEnvironmentName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
