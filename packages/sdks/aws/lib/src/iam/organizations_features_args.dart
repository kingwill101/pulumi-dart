// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_organizations_features_organizations_features_args_doc}
/// The set of arguments for OrganizationsFeatures.
/// {@endtemplate}
/// {@macro pulumi_iam_organizations_features_organizations_features_args_doc}
class const OrganizationsFeaturesArgs({
  /// List of IAM features to enable. Valid values are `RootCredentialsManagement` and `RootSessions`.
  required final pulumi.Input<List<String>> enabledFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabledFeatures': enabledFeatures};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledFeatures: pulumi.decodeInput(
        map['enabledFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
