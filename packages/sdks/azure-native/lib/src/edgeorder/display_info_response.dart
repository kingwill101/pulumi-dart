// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes product display information.
class const DisplayInfoResponse({
  /// Configuration display name.
  required final pulumi.Input<String> configurationDisplayName,

  /// Product family display name.
  required final pulumi.Input<String> productFamilyDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationDisplayName': configurationDisplayName,
      'productFamilyDisplayName': productFamilyDisplayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationDisplayName: pulumi.decodeInput(
        map['configurationDisplayName'],
        pulumi.decodeString,
      ),
      productFamilyDisplayName: pulumi.decodeInput(
        map['productFamilyDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
