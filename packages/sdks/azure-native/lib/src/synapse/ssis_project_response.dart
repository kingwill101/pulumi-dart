// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssis_environment_reference_response.dart';
import 'ssis_parameter_response.dart';

/// Ssis project.
class const SsisProjectResponse({
  /// Metadata description.
  final pulumi.Input<String?>? description,

  /// Environment reference in project
  final pulumi.Input<List<SsisEnvironmentReferenceResponse>?>? environmentRefs,

  /// Folder id which contains project.
  final pulumi.Input<double?>? folderId,

  /// Metadata id.
  final pulumi.Input<double?>? id,

  /// Metadata name.
  final pulumi.Input<String?>? name,

  /// Parameters in project
  final pulumi.Input<List<SsisParameterResponse>?>? parameters,

  /// The type of SSIS object metadata.
  /// Expected value is 'Project'.
  required final pulumi.Input<String> type,

  /// Project version.
  final pulumi.Input<double?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environmentRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SsisEnvironmentReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            environmentRefs,
            (value) =>
                pulumi.Input.encodeList<
                  SsisEnvironmentReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'folderId': ?folderId,
      'id': ?id,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<SsisParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  SsisParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentRefs: pulumi.decodeOptionalInput(
        map['environmentRefs'],
        (value) => pulumi.decodeObjectList(
          value,
          SsisEnvironmentReferenceResponse.fromMap,
        ),
      ),
      folderId: pulumi.decodeOptionalInput(
        map['folderId'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, SsisParameterResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeNumber),
    );
  }
}
