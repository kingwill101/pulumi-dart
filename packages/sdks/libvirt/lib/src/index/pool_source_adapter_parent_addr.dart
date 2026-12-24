// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_source_adapter_parent_addr_address.dart';

class const PoolSourceAdapterParentAddr({
  /// Configures the address information related to the parent device of the adapter.
  final pulumi.Input<PoolSourceAdapterParentAddrAddress?>? address,

  /// Provides a unique identifier for the address of the parent adapter.
  required final pulumi.Input<double> uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceAdapterParentAddrAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'uniqueId': uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        PoolSourceAdapterParentAddrAddress.fromMap,
      ),
      uniqueId: pulumi.decodeInput(map['uniqueId'], pulumi.decodeNumber),
    );
  }
}
