// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Account-level tool label definition.
class const RaiToolLabelPropertiesAccountScopeResponse({
  /// Dictionary of label key-value pairs for the account scope.
  final pulumi.Input<Map<String, String>?>? labelValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelValues': ?labelValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelValues: pulumi.decodeOptionalInput(
        map['labelValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
