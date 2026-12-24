// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_environment_debugmask_environment_debugmask_args_doc}
/// The set of arguments for EnvironmentDebugmask.
/// {@endtemplate}
/// {@macro pulumi_apigee_environment_debugmask_environment_debugmask_args_doc}
class const EnvironmentDebugmaskArgs({
  /// The Apigee environment associated with the debug mask, in the format
  /// `organizations/{{org_name}}/environments/{{env_name}}`.
  ///
  /// - - -
  required final pulumi.Input<String> envId,

  /// List of XPath expressions that specify the XML elements or attributes that the
  /// debug mask applies to for fault messages.
  final pulumi.Input<List<String>?>? faultXPaths,

  /// Map of namespace prefixes to URIs used to evaluate the configured XPath
  /// expressions.
  final pulumi.Input<Map<String, String>?>? namespaces,

  /// List of JSONPath expressions that specify the JSON elements or attributes that
  /// the debug mask applies to for request messages.
  final pulumi.Input<List<String>?>? requestJsonPaths,

  /// List of XPath expressions that specify the XML elements or attributes that the
  /// debug mask applies to for request messages.
  final pulumi.Input<List<String>?>? requestXPaths,

  /// List of JSONPath expressions that specify the JSON elements or attributes that
  /// the debug mask applies to for response messages.
  final pulumi.Input<List<String>?>? responseJsonPaths,

  /// List of XPath expressions that specify the XML elements or attributes that the
  /// debug mask applies to for response messages.
  final pulumi.Input<List<String>?>? responseXPaths,

  /// List of flow variables that the debug mask applies to.
  final pulumi.Input<List<String>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envId': envId,
      'faultXPaths': ?faultXPaths,
      'namespaces': ?namespaces,
      'requestJsonPaths': ?requestJsonPaths,
      'requestXPaths': ?requestXPaths,
      'responseJsonPaths': ?responseJsonPaths,
      'responseXPaths': ?responseXPaths,
      'variables': ?variables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envId: pulumi.decodeInput(map['envId'], pulumi.decodeString),
      faultXPaths: pulumi.decodeOptionalInput(
        map['faultXPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requestJsonPaths: pulumi.decodeOptionalInput(
        map['requestJsonPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requestXPaths: pulumi.decodeOptionalInput(
        map['requestXPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseJsonPaths: pulumi.decodeOptionalInput(
        map['responseJsonPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseXPaths: pulumi.decodeOptionalInput(
        map['responseXPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
