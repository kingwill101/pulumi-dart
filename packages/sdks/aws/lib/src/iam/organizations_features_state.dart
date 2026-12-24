// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OrganizationsFeatures resources.
class const OrganizationsFeaturesState({
  /// List of IAM features to enable. Valid values are `RootCredentialsManagement` and `RootSessions`.
  final pulumi.Input<List<String>?>? enabledFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabledFeatures': ?enabledFeatures};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledFeatures: pulumi.decodeOptionalInput(
        map['enabledFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
