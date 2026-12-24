// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sapsupported_sku_response.dart';

/// Result data returned by getSapVirtualInstanceInvokeSapSupportedSku.
class const GetSapVirtualInstanceInvokeSapSupportedSkuResult({
  /// Gets the list of SAP supported SKUs.
  final List<SAPSupportedSkuResponse>? supportedSkus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'supportedSkus': ?switch (supportedSkus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SAPSupportedSkuResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportedSkus: pulumi.decodeOptional(
        map['supportedSkus'],
        (value) =>
            pulumi.decodeObjectList(value, SAPSupportedSkuResponse.fromMap),
      ),
    );
  }
}
