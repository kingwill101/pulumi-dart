// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_specific_reservation_instance_property_guest_accelerator.dart';
import 'get_reservation_specific_reservation_instance_property_local_ssd.dart';

class const GetReservationSpecificReservationInstanceProperty({
  /// Guest accelerator type and count.
  required final pulumi.Input<
    List<GetReservationSpecificReservationInstancePropertyGuestAccelerator>
  >
  guestAccelerators,

  /// The amount of local ssd to reserve with each instance. This
  /// reserves disks of type 'local-ssd'.
  required final pulumi.Input<
    List<GetReservationSpecificReservationInstancePropertyLocalSsd>
  >
  localSsds,

  /// An opaque location hint used to place the allocation close to other resources. This field is for use by internal tools that use the public API.
  required final pulumi.Input<String> locationHint,

  /// The name of the machine type to reserve.
  required final pulumi.Input<String> machineType,

  /// Specifies the frequency of planned maintenance events. Possible values: ["AS_NEEDED", "PERIODIC", "RECURRENT"]
  required final pulumi.Input<String> maintenanceInterval,

  /// The minimum CPU platform for the reservation. For example,
  /// '"Intel Skylake"'. See
  /// the CPU platform availability reference](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform#availablezones)
  /// for information on available CPU platforms.
  required final pulumi.Input<String> minCpuPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<
              GetReservationSpecificReservationInstancePropertyGuestAccelerator
            >,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationSpecificReservationInstancePropertyGuestAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localSsds':
          pulumi.Input.mapInputValue<
            List<GetReservationSpecificReservationInstancePropertyLocalSsd>,
            List<Map<String, dynamic>>
          >(
            localSsds,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationSpecificReservationInstancePropertyLocalSsd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locationHint': locationHint,
      'machineType': machineType,
      'maintenanceInterval': maintenanceInterval,
      'minCpuPlatform': minCpuPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSpecificReservationInstancePropertyGuestAccelerator
              .fromMap,
        ),
      ),
      localSsds: pulumi.decodeInput(
        map['localSsds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSpecificReservationInstancePropertyLocalSsd.fromMap,
        ),
      ),
      locationHint: pulumi.decodeInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      maintenanceInterval: pulumi.decodeInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
