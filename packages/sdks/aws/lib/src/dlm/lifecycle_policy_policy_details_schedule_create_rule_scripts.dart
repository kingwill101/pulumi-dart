// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsScheduleCreateRuleScripts({
  /// Indicates whether Amazon Data Lifecycle Manager should default to crash-consistent snapshots if the pre script fails. The default is `true`.
  final pulumi.Input<bool?>? executeOperationOnScriptFailure,

  /// The SSM document that includes the pre and/or post scripts to run. In case automating VSS backups, specify `AWS_VSS_BACKUP`. In case automating application-consistent snapshots for SAP HANA workloads, specify `AWSSystemsManagerSAP-CreateDLMSnapshotForSAPHANA`. If you are using a custom SSM document that you own, specify either the name or ARN of the SSM document.
  required final pulumi.Input<String> executionHandler,

  /// Indicates the service used to execute the pre and/or post scripts. If using custom SSM documents or automating application-consistent snapshots of SAP HANA workloads, specify `AWS_SYSTEMS_MANAGER`. In case automating VSS Backups, omit this parameter. The default is `AWS_SYSTEMS_MANAGER`.
  final pulumi.Input<String?>? executionHandlerService,

  /// Specifies a timeout period, in seconds, after which Amazon Data Lifecycle Manager fails the script run attempt if it has not completed. In case automating VSS Backups, omit this parameter. The default is `10`.
  final pulumi.Input<int?>? executionTimeout,

  /// Specifies the number of times Amazon Data Lifecycle Manager should retry scripts that fail. Must be an integer between `0` and `3`. The default is `0`.
  final pulumi.Input<int?>? maximumRetryCount,

  /// List to indicate which scripts Amazon Data Lifecycle Manager should run on target instances. Pre scripts run before Amazon Data Lifecycle Manager initiates snapshot creation. Post scripts run after Amazon Data Lifecycle Manager initiates snapshot creation. Valid values: `PRE` and `POST`. The default is `PRE` and `POST`
  final pulumi.Input<List<String>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executeOperationOnScriptFailure': ?executeOperationOnScriptFailure,
      'executionHandler': executionHandler,
      'executionHandlerService': ?executionHandlerService,
      'executionTimeout': ?executionTimeout,
      'maximumRetryCount': ?maximumRetryCount,
      'stages': ?stages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executeOperationOnScriptFailure: pulumi.decodeOptionalInput(
        map['executeOperationOnScriptFailure'],
        pulumi.decodeBool,
      ),
      executionHandler: pulumi.decodeInput(
        map['executionHandler'],
        pulumi.decodeString,
      ),
      executionHandlerService: pulumi.decodeOptionalInput(
        map['executionHandlerService'],
        pulumi.decodeString,
      ),
      executionTimeout: pulumi.decodeOptionalInput(
        map['executionTimeout'],
        pulumi.decodeInt,
      ),
      maximumRetryCount: pulumi.decodeOptionalInput(
        map['maximumRetryCount'],
        pulumi.decodeInt,
      ),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
