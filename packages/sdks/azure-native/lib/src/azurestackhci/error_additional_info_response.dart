// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource management error additional info.
class const ErrorAdditionalInfoResponse({
  /// The additional info.
  required final pulumi.Input<dynamic> info,

  /// The additional info type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'info': info, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      info: pulumi.decodeInput(map['info'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
