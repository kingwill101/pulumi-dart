// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to CMK
class const CmkProfileResponse({
  /// URI of Key in AKV
  required final pulumi.Input<String> keyUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyUri': keyUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(keyUri: pulumi.decodeInput(map['keyUri'], pulumi.decodeString));
  }
}
