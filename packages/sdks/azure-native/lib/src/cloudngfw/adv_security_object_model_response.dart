// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'name_description_object_response.dart';

/// List of custom and predefined url category
class const AdvSecurityObjectModelResponse({
  /// URL entry
  required final pulumi.Input<List<NameDescriptionObjectResponse>> entry,

  /// type of object
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entry':
          pulumi.Input.mapInputValue<
            List<NameDescriptionObjectResponse>,
            List<Map<String, dynamic>>
          >(
            entry,
            (value) =>
                pulumi.Input.encodeList<
                  NameDescriptionObjectResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entry: pulumi.decodeInput(
        map['entry'],
        (value) => pulumi.decodeObjectList(
          value,
          NameDescriptionObjectResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
