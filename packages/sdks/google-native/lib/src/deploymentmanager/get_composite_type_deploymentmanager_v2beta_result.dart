// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_type_label_entry_response_deploymentmanager_v2beta.dart';
import 'operation_response_deploymentmanager_v2beta.dart';
import 'template_contents_response_deploymentmanager_v2beta.dart';

/// Result data returned by getCompositeType.
class const GetCompositeTypeDeploymentmanagerV2betaResult({
  /// An optional textual description of the resource; provided by the client when the resource is created.
  final String? description,

  /// Creation timestamp in RFC3339 text format.
  final String? insertTime,

  /// Map of labels; provided by the client when the resource is created or updated. Specifically: Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `[a-z]([-a-z0-9]*[a-z0-9])?` Label values must be between 0 and 63 characters long and must conform to the regular expression `([a-z]([-a-z0-9]*[a-z0-9])?)?`.
  final List<CompositeTypeLabelEntryResponseDeploymentmanagerV2beta>? labels,

  /// Name of the composite type, must follow the expression: `[a-z]([-a-z0-9_.]{0,61}[a-z0-9])?`.
  final String? name,

  /// The Operation that most recently ran, or is currently running, on this composite type.
  final OperationResponseDeploymentmanagerV2beta? operation,

  /// Server defined URL for the resource.
  final String? selfLink,
  final String? status,

  /// Files for the template type.
  final TemplateContentsResponseDeploymentmanagerV2beta? templateContents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'insertTime': ?insertTime,
      'labels': ?switch (labels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CompositeTypeLabelEntryResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'operation': ?operation?.toMap(),
      'selfLink': ?selfLink,
      'status': ?status,
      'templateContents': ?templateContents?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      insertTime: pulumi.decodeOptional(map['insertTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeObjectList(
          value,
          CompositeTypeLabelEntryResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operation: pulumi.decodeNullableObject(
        map['operation'],
        OperationResponseDeploymentmanagerV2beta.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      templateContents: pulumi.decodeNullableObject(
        map['templateContents'],
        TemplateContentsResponseDeploymentmanagerV2beta.fromMap,
      ),
    );
  }
}
