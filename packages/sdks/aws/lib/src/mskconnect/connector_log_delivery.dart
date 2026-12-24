// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_log_delivery_worker_log_delivery.dart';

class const ConnectorLogDelivery({
  /// Workers can send worker logs to different destination types. This configuration specifies the details of these destinations. See `workerLogDelivery` Block for details.
  required final pulumi.Input<ConnectorLogDeliveryWorkerLogDelivery>
  workerLogDelivery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workerLogDelivery':
          pulumi.Input.mapInputValue<
            ConnectorLogDeliveryWorkerLogDelivery,
            Map<String, dynamic>
          >(workerLogDelivery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workerLogDelivery: pulumi.decodeObjectInput(
        map['workerLogDelivery'],
        ConnectorLogDeliveryWorkerLogDelivery.fromMap,
      ),
    );
  }
}
