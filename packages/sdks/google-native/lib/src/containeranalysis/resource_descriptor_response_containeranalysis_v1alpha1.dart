// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceDescriptorResponseContaineranalysisV1alpha1({
  required final pulumi.Input<Map<String, String>> annotations,
  required final pulumi.Input<String> content,
  required final pulumi.Input<Map<String, String>> digest,
  required final pulumi.Input<String> downloadLocation,
  required final pulumi.Input<String> mediaType,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'content': content,
      'digest': digest,
      'downloadLocation': downloadLocation,
      'mediaType': mediaType,
      'name': name,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      digest: pulumi.decodeInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      downloadLocation: pulumi.decodeInput(
        map['downloadLocation'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeInput(map['mediaType'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
