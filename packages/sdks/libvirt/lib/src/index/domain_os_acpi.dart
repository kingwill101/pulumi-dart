// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_acpi_table.dart';

class const DomainOsAcpi({
  /// Configures ACPI tables that can be provided to the guest, influencing power management features.
  final pulumi.Input<List<DomainOsAcpiTable>?>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsAcpiTable>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  DomainOsAcpiTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(value, DomainOsAcpiTable.fromMap),
      ),
    );
  }
}
