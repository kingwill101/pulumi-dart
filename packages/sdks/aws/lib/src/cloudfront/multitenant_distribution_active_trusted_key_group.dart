// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_active_trusted_key_group_item.dart';

class const MultitenantDistributionActiveTrustedKeyGroup({
  /// Whether any of the key groups have public keys that CloudFront can use to verify the signatures of signed URLs and signed cookies.
  final pulumi.Input<bool?>? enabled,

  /// List of key groups. See Key Group Items below.
  final pulumi.Input<List<MultitenantDistributionActiveTrustedKeyGroupItem>?>?
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionActiveTrustedKeyGroupItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionActiveTrustedKeyGroupItem,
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
          MultitenantDistributionActiveTrustedKeyGroupItem.fromMap,
        ),
      ),
    );
  }
}
