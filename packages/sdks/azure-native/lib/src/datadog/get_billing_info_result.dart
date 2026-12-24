// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_saa_sinfo_response.dart';
import 'partner_billing_entity_response.dart';

/// Result data returned by getBillingInfo.
class const GetBillingInfoResult({
  /// Marketplace Subscription details
  final MarketplaceSaaSInfoResponse? marketplaceSaasInfo,

  /// Partner Billing Entity details: Organization Info
  final PartnerBillingEntityResponse? partnerBillingEntity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplaceSaasInfo': ?marketplaceSaasInfo?.toMap(),
      'partnerBillingEntity': ?partnerBillingEntity?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplaceSaasInfo: pulumi.decodeNullableObject(
        map['marketplaceSaasInfo'],
        MarketplaceSaaSInfoResponse.fromMap,
      ),
      partnerBillingEntity: pulumi.decodeNullableObject(
        map['partnerBillingEntity'],
        PartnerBillingEntityResponse.fromMap,
      ),
    );
  }
}
