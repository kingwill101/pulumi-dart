// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monthly_transfer_response.dart';
import 'port_response.dart';

/// Definition of Networking
class const NetworkingResponse({
  /// Monthly Transfer of the Instance.
  final pulumi.Input<MonthlyTransferResponse?>? monthlyTransfer,

  /// Ports to the Instance.
  final pulumi.Input<List<PortResponse>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthlyTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            MonthlyTransferResponse,
            Map<String, dynamic>
          >(monthlyTransfer, (value) => value.toMap()),
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortResponse>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<PortResponse, Map<String, dynamic>>(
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
        MonthlyTransferResponse.fromMap,
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(value, PortResponse.fromMap),
      ),
    );
  }
}
