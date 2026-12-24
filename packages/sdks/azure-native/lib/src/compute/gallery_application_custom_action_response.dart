// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_custom_action_parameter_response.dart';

/// A custom action that can be performed with a Gallery Application Version.
class const GalleryApplicationCustomActionResponse({
  /// Description to help the users understand what this custom action does.
  final pulumi.Input<String?>? description,

  /// The name of the custom action.  Must be unique within the Gallery Application Version.
  required final pulumi.Input<String> name,

  /// The parameters that this custom action uses
  final pulumi.Input<List<GalleryApplicationCustomActionParameterResponse>?>?
  parameters,

  /// The script to run when executing this custom action.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryApplicationCustomActionParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryApplicationCustomActionParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'script': script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryApplicationCustomActionParameterResponse.fromMap,
        ),
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
