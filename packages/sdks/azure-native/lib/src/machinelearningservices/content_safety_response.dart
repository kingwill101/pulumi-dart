// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContentSafetyResponse({
  /// [Required] Specifies the status of content safety.
  required final pulumi.Input<String> contentSafetyStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contentSafetyStatus': contentSafetyStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentSafetyStatus: pulumi.decodeInput(
        map['contentSafetyStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
