// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The iOS apps that are allowed to use the key.
class const IosKeyRestrictionsResponse({
  /// A list of bundle IDs that are allowed when making API calls with this key.
  required final pulumi.Input<List<String>> allowedBundleIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedBundleIds': allowedBundleIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedBundleIds: pulumi.decodeInput(
        map['allowedBundleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
