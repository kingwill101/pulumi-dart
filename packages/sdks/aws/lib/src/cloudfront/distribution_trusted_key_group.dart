// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_trusted_key_group_item.dart';

class const DistributionTrustedKeyGroup({
  /// Whether the distribution is enabled to accept end user requests for content.
  final pulumi.Input<bool?>? enabled,

  /// List of nested attributes for each trusted signer
  final pulumi.Input<List<DistributionTrustedKeyGroupItem>?>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionTrustedKeyGroupItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionTrustedKeyGroupItem,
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
          DistributionTrustedKeyGroupItem.fromMap,
        ),
      ),
    );
  }
}
