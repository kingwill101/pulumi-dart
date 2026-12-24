// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_feature_registration_properties.dart';

/// {@template pulumi_features_subscription_feature_registration_args_doc}
/// The set of arguments for SubscriptionFeatureRegistration.
/// {@endtemplate}
/// {@macro pulumi_features_subscription_feature_registration_args_doc}
class const SubscriptionFeatureRegistrationArgs({
  /// The feature name.
  final pulumi.Input<String?>? featureName,
  final pulumi.Input<SubscriptionFeatureRegistrationProperties?>? properties,

  /// The provider namespace.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': ?featureName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionFeatureRegistrationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SubscriptionFeatureRegistrationProperties.fromMap,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
