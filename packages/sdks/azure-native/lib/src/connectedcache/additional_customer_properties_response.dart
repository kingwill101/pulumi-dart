// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing customer for connected cache resource
class const AdditionalCustomerPropertiesResponse({
  /// Customer resource Asn (autonomous system number).
  final pulumi.Input<String?>? customerAsn,

  /// Customer resource estimated Asn peering peak in Gbps.
  required final pulumi.Input<double> customerAsnEstimatedEgressPeekGbps,

  /// Customer resource contact email.
  final pulumi.Input<String?>? customerEmail,

  /// Customer resource entitlement expiration date string.
  final pulumi.Input<String?>? customerEntitlementExpiration,

  /// Customer resource entitlement Sku Guid.
  final pulumi.Input<String?>? customerEntitlementSkuGuid,

  /// Customer resource entitlement Sku Id.
  final pulumi.Input<String?>? customerEntitlementSkuId,

  /// Customer resource entitlement Sku name.
  final pulumi.Input<String?>? customerEntitlementSkuName,

  /// Customer resource owner organization name.
  required final pulumi.Input<String> customerOrgName,

  /// Customer resource average egress in Mbps.
  required final pulumi.Input<double>
  customerPropertiesOverviewAverageEgressMbps,

  /// Customer resource average cache miss throughput in Mbps.
  required final pulumi.Input<double> customerPropertiesOverviewAverageMissMbps,

  /// Customer resource cache efficiency.
  required final pulumi.Input<double> customerPropertiesOverviewCacheEfficiency,

  /// Customer resource total healthy cache nodes.
  required final pulumi.Input<int>
  customerPropertiesOverviewCacheNodesHealthyCount,

  /// Customer resource total unhealthy cache nodes.
  required final pulumi.Input<int>
  customerPropertiesOverviewCacheNodesUnhealthyCount,

  /// Customer resource maximum egress in Mbps.
  required final pulumi.Input<double> customerPropertiesOverviewEgressMbpsMax,

  /// Customer resource peak egress timestamp.
  required final pulumi.Input<String>
  customerPropertiesOverviewEgressMbpsMaxDateTime,

  /// Customer resource maximum cache miss throughput in Mbps.
  required final pulumi.Input<double> customerPropertiesOverviewMissMbpsMax,

  /// Customer resource peak cache miss throughput timestamp.
  required final pulumi.Input<String>
  customerPropertiesOverviewMissMbpsMaxDateTime,

  /// Customer resource transit Asn (autonomous system number).
  final pulumi.Input<String?>? customerTransitAsn,

  /// Customer resource transit state.
  final pulumi.Input<String?>? customerTransitState,

  /// Optional property #1 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty1,

  /// Optional property #2 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty2,

  /// Optional property #3 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty3,

  /// Optional property #4 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty4,

  /// Optional property #5 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty5,

  /// Customer resource last PeeringDB update timestamp.
  required final pulumi.Input<String> peeringDbLastUpdateDate,

  /// Customer resource last PeeringDB update timestamp.
  required final pulumi.Input<String> peeringDbLastUpdateTime,

  /// Customer resource signup phase status code as integer.
  required final pulumi.Input<int> signupPhaseStatusCode,

  /// Customer resource signup phase status as string text.
  required final pulumi.Input<String> signupPhaseStatusText,

  /// Customer resource signup status as boolean.
  required final pulumi.Input<bool> signupStatus,

  /// Customer resource signup status as integer code.
  required final pulumi.Input<int> signupStatusCode,

  /// Customer resource signup status as string text.
  required final pulumi.Input<String> signupStatusText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerAsn': ?customerAsn,
      'customerAsnEstimatedEgressPeekGbps': customerAsnEstimatedEgressPeekGbps,
      'customerEmail': ?customerEmail,
      'customerEntitlementExpiration': ?customerEntitlementExpiration,
      'customerEntitlementSkuGuid': ?customerEntitlementSkuGuid,
      'customerEntitlementSkuId': ?customerEntitlementSkuId,
      'customerEntitlementSkuName': ?customerEntitlementSkuName,
      'customerOrgName': customerOrgName,
      'customerPropertiesOverviewAverageEgressMbps':
          customerPropertiesOverviewAverageEgressMbps,
      'customerPropertiesOverviewAverageMissMbps':
          customerPropertiesOverviewAverageMissMbps,
      'customerPropertiesOverviewCacheEfficiency':
          customerPropertiesOverviewCacheEfficiency,
      'customerPropertiesOverviewCacheNodesHealthyCount':
          customerPropertiesOverviewCacheNodesHealthyCount,
      'customerPropertiesOverviewCacheNodesUnhealthyCount':
          customerPropertiesOverviewCacheNodesUnhealthyCount,
      'customerPropertiesOverviewEgressMbpsMax':
          customerPropertiesOverviewEgressMbpsMax,
      'customerPropertiesOverviewEgressMbpsMaxDateTime':
          customerPropertiesOverviewEgressMbpsMaxDateTime,
      'customerPropertiesOverviewMissMbpsMax':
          customerPropertiesOverviewMissMbpsMax,
      'customerPropertiesOverviewMissMbpsMaxDateTime':
          customerPropertiesOverviewMissMbpsMaxDateTime,
      'customerTransitAsn': ?customerTransitAsn,
      'customerTransitState': ?customerTransitState,
      'optionalProperty1': ?optionalProperty1,
      'optionalProperty2': ?optionalProperty2,
      'optionalProperty3': ?optionalProperty3,
      'optionalProperty4': ?optionalProperty4,
      'optionalProperty5': ?optionalProperty5,
      'peeringDbLastUpdateDate': peeringDbLastUpdateDate,
      'peeringDbLastUpdateTime': peeringDbLastUpdateTime,
      'signupPhaseStatusCode': signupPhaseStatusCode,
      'signupPhaseStatusText': signupPhaseStatusText,
      'signupStatus': signupStatus,
      'signupStatusCode': signupStatusCode,
      'signupStatusText': signupStatusText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerAsn: pulumi.decodeOptionalInput(
        map['customerAsn'],
        pulumi.decodeString,
      ),
      customerAsnEstimatedEgressPeekGbps: pulumi.decodeInput(
        map['customerAsnEstimatedEgressPeekGbps'],
        pulumi.decodeNumber,
      ),
      customerEmail: pulumi.decodeOptionalInput(
        map['customerEmail'],
        pulumi.decodeString,
      ),
      customerEntitlementExpiration: pulumi.decodeOptionalInput(
        map['customerEntitlementExpiration'],
        pulumi.decodeString,
      ),
      customerEntitlementSkuGuid: pulumi.decodeOptionalInput(
        map['customerEntitlementSkuGuid'],
        pulumi.decodeString,
      ),
      customerEntitlementSkuId: pulumi.decodeOptionalInput(
        map['customerEntitlementSkuId'],
        pulumi.decodeString,
      ),
      customerEntitlementSkuName: pulumi.decodeOptionalInput(
        map['customerEntitlementSkuName'],
        pulumi.decodeString,
      ),
      customerOrgName: pulumi.decodeInput(
        map['customerOrgName'],
        pulumi.decodeString,
      ),
      customerPropertiesOverviewAverageEgressMbps: pulumi.decodeInput(
        map['customerPropertiesOverviewAverageEgressMbps'],
        pulumi.decodeNumber,
      ),
      customerPropertiesOverviewAverageMissMbps: pulumi.decodeInput(
        map['customerPropertiesOverviewAverageMissMbps'],
        pulumi.decodeNumber,
      ),
      customerPropertiesOverviewCacheEfficiency: pulumi.decodeInput(
        map['customerPropertiesOverviewCacheEfficiency'],
        pulumi.decodeNumber,
      ),
      customerPropertiesOverviewCacheNodesHealthyCount: pulumi.decodeInput(
        map['customerPropertiesOverviewCacheNodesHealthyCount'],
        pulumi.decodeInt,
      ),
      customerPropertiesOverviewCacheNodesUnhealthyCount: pulumi.decodeInput(
        map['customerPropertiesOverviewCacheNodesUnhealthyCount'],
        pulumi.decodeInt,
      ),
      customerPropertiesOverviewEgressMbpsMax: pulumi.decodeInput(
        map['customerPropertiesOverviewEgressMbpsMax'],
        pulumi.decodeNumber,
      ),
      customerPropertiesOverviewEgressMbpsMaxDateTime: pulumi.decodeInput(
        map['customerPropertiesOverviewEgressMbpsMaxDateTime'],
        pulumi.decodeString,
      ),
      customerPropertiesOverviewMissMbpsMax: pulumi.decodeInput(
        map['customerPropertiesOverviewMissMbpsMax'],
        pulumi.decodeNumber,
      ),
      customerPropertiesOverviewMissMbpsMaxDateTime: pulumi.decodeInput(
        map['customerPropertiesOverviewMissMbpsMaxDateTime'],
        pulumi.decodeString,
      ),
      customerTransitAsn: pulumi.decodeOptionalInput(
        map['customerTransitAsn'],
        pulumi.decodeString,
      ),
      customerTransitState: pulumi.decodeOptionalInput(
        map['customerTransitState'],
        pulumi.decodeString,
      ),
      optionalProperty1: pulumi.decodeOptionalInput(
        map['optionalProperty1'],
        pulumi.decodeString,
      ),
      optionalProperty2: pulumi.decodeOptionalInput(
        map['optionalProperty2'],
        pulumi.decodeString,
      ),
      optionalProperty3: pulumi.decodeOptionalInput(
        map['optionalProperty3'],
        pulumi.decodeString,
      ),
      optionalProperty4: pulumi.decodeOptionalInput(
        map['optionalProperty4'],
        pulumi.decodeString,
      ),
      optionalProperty5: pulumi.decodeOptionalInput(
        map['optionalProperty5'],
        pulumi.decodeString,
      ),
      peeringDbLastUpdateDate: pulumi.decodeInput(
        map['peeringDbLastUpdateDate'],
        pulumi.decodeString,
      ),
      peeringDbLastUpdateTime: pulumi.decodeInput(
        map['peeringDbLastUpdateTime'],
        pulumi.decodeString,
      ),
      signupPhaseStatusCode: pulumi.decodeInput(
        map['signupPhaseStatusCode'],
        pulumi.decodeInt,
      ),
      signupPhaseStatusText: pulumi.decodeInput(
        map['signupPhaseStatusText'],
        pulumi.decodeString,
      ),
      signupStatus: pulumi.decodeInput(map['signupStatus'], pulumi.decodeBool),
      signupStatusCode: pulumi.decodeInput(
        map['signupStatusCode'],
        pulumi.decodeInt,
      ),
      signupStatusText: pulumi.decodeInput(
        map['signupStatusText'],
        pulumi.decodeString,
      ),
    );
  }
}
