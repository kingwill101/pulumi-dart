// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceDescriptorContaineranalysisV1alpha1({
  final pulumi.Input<Map<String, String>?>? annotations,
  final pulumi.Input<String?>? content,
  final pulumi.Input<Map<String, String>?>? digest,
  final pulumi.Input<String?>? downloadLocation,
  final pulumi.Input<String?>? mediaType,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'content': ?content,
      'digest': ?digest,
      'downloadLocation': ?downloadLocation,
      'mediaType': ?mediaType,
      'name': ?name,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      digest: pulumi.decodeOptionalInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      downloadLocation: pulumi.decodeOptionalInput(
        map['downloadLocation'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeOptionalInput(
        map['mediaType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
