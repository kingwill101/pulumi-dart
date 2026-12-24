// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SchemaBundleProtoSchema({
  /// Base64 encoded content of the file.
  required final pulumi.Input<String> protoDescriptors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protoDescriptors': protoDescriptors};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protoDescriptors: pulumi.decodeInput(
        map['protoDescriptors'],
        pulumi.decodeString,
      ),
    );
  }
}
