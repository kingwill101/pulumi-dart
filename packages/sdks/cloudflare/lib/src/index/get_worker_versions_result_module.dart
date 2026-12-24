// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultModule({
  /// The base64-encoded module content.
  required final pulumi.Input<String> contentBase64,

  /// The content type of the module.
  required final pulumi.Input<String> contentType,

  /// The name of the module.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentBase64': contentBase64,
      'contentType': contentType,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentBase64: pulumi.decodeInput(
        map['contentBase64'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
