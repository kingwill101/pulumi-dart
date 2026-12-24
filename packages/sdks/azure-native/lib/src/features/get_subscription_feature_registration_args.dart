// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_features_get_subscription_feature_registration_args_doc}
/// Arguments for getSubscriptionFeatureRegistration.
/// {@endtemplate}
/// {@macro pulumi_features_get_subscription_feature_registration_args_doc}
class const GetSubscriptionFeatureRegistrationArgs({
  /// The feature name.
  required final pulumi.Input<String> featureName,

  /// The provider namespace.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': featureName,
      'providerNamespace': providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeInput(map['featureName'], pulumi.decodeString),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
