// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monthly_transfer.dart';
import 'port.dart';

/// Definition of Networking
class const Networking({
  /// Monthly Transfer of the Instance.
  final pulumi.Input<MonthlyTransfer?>? monthlyTransfer,

  /// Ports to the Instance.
  final pulumi.Input<List<Port>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthlyTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            MonthlyTransfer,
            Map<String, dynamic>
          >(monthlyTransfer, (value) => value.toMap()),
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<Port>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) => pulumi.Input.encodeList<Port, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthlyTransfer: pulumi.decodeOptionalObjectInput(
        map['monthlyTransfer'],
        MonthlyTransfer.fromMap,
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(value, Port.fromMap),
      ),
    );
  }
}
