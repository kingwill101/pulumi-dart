// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getScriptExecution.
class const GetScriptExecutionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Standard error output stream from the powershell execution
  final List<String>? errors,

  /// Error message if the script was able to run, but if the script itself had
  /// errors or powershell threw an exception
  final String? failureReason,

  /// Time the script execution was finished
  final String? finishedAt,

  /// Parameters that will be hidden/not visible to ARM, such as passwords and
  /// credentials
  final List<dynamic>? hiddenParameters,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Standard information out stream from the powershell execution
  final List<String>? information,

  /// The name of the resource
  final String? name,

  /// User-defined dictionary.
  final Map<String, dynamic>? namedOutputs,

  /// Standard output stream from the powershell execution
  final List<String>? output,

  /// Parameters the script will accept
  final List<dynamic>? parameters,

  /// The state of the script execution resource
  final String? provisioningState,

  /// Time to live for the resource. If not provided, will be available for 60 days
  final String? retention,

  /// A reference to the script cmdlet resource if user is running a AVS script
  final String? scriptCmdletId,

  /// Time the script execution was started
  final String? startedAt,

  /// Time the script execution was submitted
  final String? submittedAt,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time limit for execution
  final String? timeout,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Standard warning out stream from the powershell execution
  final List<String>? warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'errors': ?errors,
      'failureReason': ?failureReason,
      'finishedAt': ?finishedAt,
      'hiddenParameters': ?hiddenParameters,
      'id': ?id,
      'information': ?information,
      'name': ?name,
      'namedOutputs': ?namedOutputs,
      'output': ?output,
      'parameters': ?parameters,
      'provisioningState': ?provisioningState,
      'retention': ?retention,
      'scriptCmdletId': ?scriptCmdletId,
      'startedAt': ?startedAt,
      'submittedAt': ?submittedAt,
      'systemData': ?systemData?.toMap(),
      'timeout': ?timeout,
      'type': ?type,
      'warnings': ?warnings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      finishedAt: pulumi.decodeOptional(map['finishedAt'], pulumi.decodeString),
      hiddenParameters: pulumi.decodeOptional(
        map['hiddenParameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      information: pulumi.decodeOptional(
        map['information'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namedOutputs: pulumi.decodeOptional(
        map['namedOutputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      output: pulumi.decodeOptional(
        map['output'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retention: pulumi.decodeOptional(map['retention'], pulumi.decodeString),
      scriptCmdletId: pulumi.decodeOptional(
        map['scriptCmdletId'],
        pulumi.decodeString,
      ),
      startedAt: pulumi.decodeOptional(map['startedAt'], pulumi.decodeString),
      submittedAt: pulumi.decodeOptional(
        map['submittedAt'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      warnings: pulumi.decodeOptional(
        map['warnings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
