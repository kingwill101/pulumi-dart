// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Enterprise settings of a Grafana instance
class const EnterpriseConfigurationsResponse({
  /// The AutoRenew setting of the Enterprise subscription
  final pulumi.Input<String?>? marketplaceAutoRenew,

  /// The Plan Id of the Azure Marketplace subscription for the Enterprise plugins
  final pulumi.Input<String?>? marketplacePlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplaceAutoRenew': ?marketplaceAutoRenew,
      'marketplacePlanId': ?marketplacePlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplaceAutoRenew: pulumi.decodeOptionalInput(
        map['marketplaceAutoRenew'],
        pulumi.decodeString,
      ),
      marketplacePlanId: pulumi.decodeOptionalInput(
        map['marketplacePlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
