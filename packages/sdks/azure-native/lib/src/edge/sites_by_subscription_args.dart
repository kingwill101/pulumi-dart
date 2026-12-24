// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_properties.dart';

/// {@template pulumi_edge_sites_by_subscription_args_doc}
/// The set of arguments for SitesBySubscription.
/// {@endtemplate}
/// {@macro pulumi_edge_sites_by_subscription_args_doc}
class const SitesBySubscriptionArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<SiteProperties?>? properties,

  /// The name of the Site
  final pulumi.Input<String?>? siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SiteProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'siteName': ?siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SiteProperties.fromMap,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
    );
  }
}
