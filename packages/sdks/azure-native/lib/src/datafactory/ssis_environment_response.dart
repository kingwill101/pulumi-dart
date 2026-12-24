// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssis_variable_response.dart';

/// Ssis environment.
class const SsisEnvironmentResponse({
  /// Metadata description.
  final pulumi.Input<String?>? description,

  /// Folder id which contains environment.
  final pulumi.Input<double?>? folderId,

  /// Metadata id.
  final pulumi.Input<double?>? id,

  /// Metadata name.
  final pulumi.Input<String?>? name,

  /// The type of SSIS object metadata.
  /// Expected value is 'Environment'.
  required final pulumi.Input<String> type,

  /// Variable in environment
  final pulumi.Input<List<SsisVariableResponse>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'folderId': ?folderId,
      'id': ?id,
      'name': ?name,
      'type': type,
      'variables':
          ?pulumi.Input.mapOptionalInputValue<
            List<SsisVariableResponse>,
            List<Map<String, dynamic>>
          >(
            variables,
            (value) =>
                pulumi.Input.encodeList<
                  SsisVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeOptionalInput(
        map['folderId'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeObjectList(value, SsisVariableResponse.fromMap),
      ),
    );
  }
}
