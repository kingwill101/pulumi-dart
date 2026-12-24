// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_artifact_type.dart';

/// Application definition artifact.
class const ApplicationDefinitionArtifact({
  /// The managed application definition artifact name.
  required final pulumi.Input<dynamic> name,

  /// The managed application definition artifact type.
  required final pulumi.Input<ApplicationArtifactType> type,

  /// The managed application definition artifact blob uri.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'type': pulumi.Input.mapInputValue<ApplicationArtifactType, String>(
        type,
        (value) => value.wireValue,
      ),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], (value) => value),
      type: pulumi.decodeEnumInput(
        map['type'],
        ApplicationArtifactType.fromValue,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
