// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fields specific for BigQuery routines.
class const GoogleCloudDatacatalogV1BigQueryRoutineSpecResponse({
  /// Paths of the imported libraries.
  required final pulumi.Input<List<String>> importedLibraries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'importedLibraries': importedLibraries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importedLibraries: pulumi.decodeInput(
        map['importedLibraries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
