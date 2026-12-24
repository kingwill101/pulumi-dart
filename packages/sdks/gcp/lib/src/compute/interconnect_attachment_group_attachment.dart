// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectAttachmentGroupAttachment({
  /// (Optional)
  final pulumi.Input<String?>? attachment,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attachment': ?attachment, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachment: pulumi.decodeOptionalInput(
        map['attachment'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
