// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_client_function_parameter.dart';
import 'app_version_snapshot_tool_client_function_response.dart';

class const AppVersionSnapshotToolClientFunction({
  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Identifier. The unique identifier of the toolset.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? name,

  /// (Output)
  /// Represents a select subset of an OpenAPI 3.0 schema object.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolClientFunctionParameter>?>?
  parameters,

  /// (Output)
  /// Represents a select subset of an OpenAPI 3.0 schema object.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolClientFunctionResponse>?>?
  responses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolClientFunctionParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolClientFunctionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolClientFunctionResponse>,
            List<Map<String, dynamic>>
          >(
            responses,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolClientFunctionResponse,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolClientFunctionParameter.fromMap,
        ),
      ),
      responses: pulumi.decodeOptionalInput(
        map['responses'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolClientFunctionResponse.fromMap,
        ),
      ),
    );
  }
}
