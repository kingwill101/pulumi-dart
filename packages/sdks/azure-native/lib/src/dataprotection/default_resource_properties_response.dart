// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Default source properties
class const DefaultResourcePropertiesResponse({
  /// Type of the specific object - used for deserializing
  /// Expected value is 'DefaultResourceProperties'.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectType': objectType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
