// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata associated with PartnerTenant and is provided by the Partner.
class const GoogleCloudBeyondcorpPartnerservicesV1alphaPartnerMetadataResponse({
  /// Optional. UUID used by the Partner to refer to the PartnerTenant in their internal systems.
  required final pulumi.Input<String> internalTenantId,

  /// Optional. UUID used by the Partner to refer to the PartnerTenant in their internal systems.
  required final pulumi.Input<String> partnerTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalTenantId': internalTenantId,
      'partnerTenantId': partnerTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internalTenantId: pulumi.decodeInput(
        map['internalTenantId'],
        pulumi.decodeString,
      ),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
