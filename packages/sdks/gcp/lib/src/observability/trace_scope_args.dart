// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_observability_trace_scope_trace_scope_args_doc}
/// The set of arguments for TraceScope.
/// {@endtemplate}
/// {@macro pulumi_observability_trace_scope_trace_scope_args_doc}
class const TraceScopeArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Describes this trace scope.
  /// The maximum length of the description is 8000 characters.
  final pulumi.Input<String?>? description,

  /// GCP region the TraceScope is stored in. Only `global` is supported.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Names of the projects that are included in this trace scope.
  /// *  `projects/[PROJECT_ID]`
  /// A trace scope can include a maximum of 20 projects.
  required final pulumi.Input<List<String>> resourceNames,

  /// A client-assigned identifier for the trace scope.
  required final pulumi.Input<String> traceScopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'location': location,
      'project': ?project,
      'resourceNames': resourceNames,
      'traceScopeId': traceScopeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceNames: pulumi.decodeInput(
        map['resourceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      traceScopeId: pulumi.decodeInput(
        map['traceScopeId'],
        pulumi.decodeString,
      ),
    );
  }
}
