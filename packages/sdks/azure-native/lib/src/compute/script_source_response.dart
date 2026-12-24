// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_script_parameter_response.dart';

/// The source script from which the Script Version is going to be created.
class const ScriptSourceResponse({
  /// Optional. Any input parameters that needs to passed to the script and are accessed within the script for its execution.
  final pulumi.Input<List<GalleryScriptParameterResponse>?>? parameters,

  /// Required. The link of the source script, it must be a readable storage blob with SAS URI or publicly accessible URI or managed identity enabled.
  required final pulumi.Input<String> scriptLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryScriptParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryScriptParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scriptLink': scriptLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryScriptParameterResponse.fromMap,
        ),
      ),
      scriptLink: pulumi.decodeInput(map['scriptLink'], pulumi.decodeString),
    );
  }
}
