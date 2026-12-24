// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bi_reservation_preferred_table.dart';

/// {@template pulumi_bigquery_bi_reservation_bi_reservation_args_doc}
/// The set of arguments for BiReservation.
/// {@endtemplate}
/// {@macro pulumi_bigquery_bi_reservation_bi_reservation_args_doc}
class const BiReservationArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// LOCATION_DESCRIPTION
  required final pulumi.Input<String> location,

  /// Preferred tables to use BI capacity for.
  /// Structure is documented below.
  final pulumi.Input<List<BiReservationPreferredTable>?>? preferredTables,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Size of a reservation, in bytes.
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'preferredTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<BiReservationPreferredTable>,
            List<Map<String, dynamic>>
          >(
            preferredTables,
            (value) =>
                pulumi.Input.encodeList<
                  BiReservationPreferredTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      preferredTables: pulumi.decodeOptionalInput(
        map['preferredTables'],
        (value) =>
            pulumi.decodeObjectList(value, BiReservationPreferredTable.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
