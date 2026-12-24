// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_trusted_signer_item.dart';

class const DistributionTrustedSigner({
  /// Whether the distribution is enabled to accept end user requests for content.
  final pulumi.Input<bool?>? enabled,

  /// List of nested attributes for each trusted signer
  final pulumi.Input<List<DistributionTrustedSignerItem>?>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionTrustedSignerItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionTrustedSignerItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionTrustedSignerItem.fromMap,
        ),
      ),
    );
  }
}
