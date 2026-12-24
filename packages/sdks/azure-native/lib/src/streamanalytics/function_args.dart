// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_function_args_doc}
/// The set of arguments for Function.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_function_args_doc}
class const FunctionArgs({
  /// The name of the function.
  final pulumi.Input<String?>? functionName,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with a function.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': ?functionName,
      'jobName': jobName,
      'name': ?name,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
