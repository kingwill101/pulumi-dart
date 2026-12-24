// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSupportedDatabaseFlagsSupportedDatabaseFlagStringRestrictions({
  /// The list of allowed values, if bounded. This field will be empty if there is a unbounded number of allowed values.
  required final pulumi.Input<List<String>> allowedValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedValues': allowedValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
