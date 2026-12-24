// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_sites_by_subscription_args_doc}
/// Arguments for getSitesBySubscription.
/// {@endtemplate}
/// {@macro pulumi_edge_get_sites_by_subscription_args_doc}
class const GetSitesBySubscriptionArgs({
  /// The name of the Site
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'siteName': siteName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
