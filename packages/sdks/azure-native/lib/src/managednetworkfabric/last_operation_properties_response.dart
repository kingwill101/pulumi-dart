// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the last operations performed on the resource
class const LastOperationPropertiesResponse({
  /// Details status of the last operation performed on the resource.
  required final pulumi.Input<String> details,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'details': details};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
    );
  }
}
