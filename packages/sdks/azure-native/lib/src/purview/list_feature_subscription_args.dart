// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_purview_list_feature_subscription_args_doc}
/// Arguments for listFeatureSubscription.
/// {@endtemplate}
/// {@macro pulumi_purview_list_feature_subscription_args_doc}
class const ListFeatureSubscriptionArgs({
  /// Set of features
  final pulumi.Input<List<String>?>? features,

  /// Location of feature.
  required final pulumi.Input<String> locations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'features': ?features, 'locations': locations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeInput(map['locations'], pulumi.decodeString),
    );
  }
}
