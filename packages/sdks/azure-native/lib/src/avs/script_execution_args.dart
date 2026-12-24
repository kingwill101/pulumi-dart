// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_script_execution_args_doc}
/// The set of arguments for ScriptExecution.
/// {@endtemplate}
/// {@macro pulumi_avs_script_execution_args_doc}
class const ScriptExecutionArgs({
  /// Error message if the script was able to run, but if the script itself had
  /// errors or powershell threw an exception
  final pulumi.Input<String?>? failureReason,

  /// Parameters that will be hidden/not visible to ARM, such as passwords and
  /// credentials
  final pulumi.Input<List<dynamic>?>? hiddenParameters,

  /// User-defined dictionary.
  final pulumi.Input<Map<String, dynamic>?>? namedOutputs,

  /// Standard output stream from the powershell execution
  final pulumi.Input<List<String>?>? output,

  /// Parameters the script will accept
  final pulumi.Input<List<dynamic>?>? parameters,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Time to live for the resource. If not provided, will be available for 60 days
  final pulumi.Input<String?>? retention,

  /// A reference to the script cmdlet resource if user is running a AVS script
  final pulumi.Input<String?>? scriptCmdletId,

  /// Name of the script cmdlet.
  final pulumi.Input<String?>? scriptExecutionName,

  /// Time limit for execution
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': ?failureReason,
      'hiddenParameters': ?hiddenParameters,
      'namedOutputs': ?namedOutputs,
      'output': ?output,
      'parameters': ?parameters,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'retention': ?retention,
      'scriptCmdletId': ?scriptCmdletId,
      'scriptExecutionName': ?scriptExecutionName,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      hiddenParameters: pulumi.decodeOptionalInput(
        map['hiddenParameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      namedOutputs: pulumi.decodeOptionalInput(
        map['namedOutputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      output: pulumi.decodeOptionalInput(
        map['output'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retention: pulumi.decodeOptionalInput(
        map['retention'],
        pulumi.decodeString,
      ),
      scriptCmdletId: pulumi.decodeOptionalInput(
        map['scriptCmdletId'],
        pulumi.decodeString,
      ),
      scriptExecutionName: pulumi.decodeOptionalInput(
        map['scriptExecutionName'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
