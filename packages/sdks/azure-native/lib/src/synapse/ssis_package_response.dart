// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssis_parameter_response.dart';

/// Ssis Package.
class const SsisPackageResponse({
  /// Metadata description.
  final pulumi.Input<String?>? description,

  /// Folder id which contains package.
  final pulumi.Input<double?>? folderId,

  /// Metadata id.
  final pulumi.Input<double?>? id,

  /// Metadata name.
  final pulumi.Input<String?>? name,

  /// Parameters in package
  final pulumi.Input<List<SsisParameterResponse>?>? parameters,

  /// Project id which contains package.
  final pulumi.Input<double?>? projectId,

  /// Project version which contains package.
  final pulumi.Input<double?>? projectVersion,

  /// The type of SSIS object metadata.
  /// Expected value is 'Package'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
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
      'projectId': ?projectId,
      'projectVersion': ?projectVersion,
      'type': type,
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, SsisParameterResponse.fromMap),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeNumber,
      ),
      projectVersion: pulumi.decodeOptionalInput(
        map['projectVersion'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
