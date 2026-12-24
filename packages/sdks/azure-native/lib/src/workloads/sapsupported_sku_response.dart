// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP supported SKU.
class const SAPSupportedSkuResponse({
  /// True if the Sku is certified for App server in the SAP system.
  final pulumi.Input<bool?>? isAppServerCertified,

  /// True if the Sku is certified for Database server in the SAP system.
  final pulumi.Input<bool?>? isDatabaseCertified,

  /// The VM Sku.
  final pulumi.Input<String?>? vmSku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isAppServerCertified': ?isAppServerCertified,
      'isDatabaseCertified': ?isDatabaseCertified,
      'vmSku': ?vmSku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isAppServerCertified: pulumi.decodeOptionalInput(
        map['isAppServerCertified'],
        pulumi.decodeBool,
      ),
      isDatabaseCertified: pulumi.decodeOptionalInput(
        map['isDatabaseCertified'],
        pulumi.decodeBool,
      ),
      vmSku: pulumi.decodeOptionalInput(map['vmSku'], pulumi.decodeString),
    );
  }
}
