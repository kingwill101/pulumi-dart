// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_source_initiator_iqn.dart';

class const PoolSourceInitiator({
  /// Configures the iSCSI Qualified Name (IQN) for the initiator connecting to the storage source.
  final pulumi.Input<PoolSourceInitiatorIqn?>? iqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iqn':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceInitiatorIqn,
            Map<String, dynamic>
          >(iqn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iqn: pulumi.decodeOptionalObjectInput(
        map['iqn'],
        PoolSourceInitiatorIqn.fromMap,
      ),
    );
  }
}
