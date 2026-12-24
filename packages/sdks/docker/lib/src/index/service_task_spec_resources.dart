// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_task_spec_resources_limits.dart';
import 'service_task_spec_resources_reservation.dart';

class const ServiceTaskSpecResources({
  /// Describes the resources which can be advertised by a node and requested by a task
  final pulumi.Input<ServiceTaskSpecResourcesLimits?>? limits,

  /// An object describing the resources which can be advertised by a node and requested by a task
  final pulumi.Input<ServiceTaskSpecResourcesReservation?>? reservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecResourcesLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'reservation':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecResourcesReservation,
            Map<String, dynamic>
          >(reservation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ServiceTaskSpecResourcesLimits.fromMap,
      ),
      reservation: pulumi.decodeOptionalObjectInput(
        map['reservation'],
        ServiceTaskSpecResourcesReservation.fromMap,
      ),
    );
  }
}
