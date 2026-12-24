// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fields specific for BigQuery routines.
class const GoogleCloudDatacatalogV1BigQueryRoutineSpec({
  /// Paths of the imported libraries.
  final pulumi.Input<List<String>?>? importedLibraries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'importedLibraries': ?importedLibraries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importedLibraries: pulumi.decodeOptionalInput(
        map['importedLibraries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
