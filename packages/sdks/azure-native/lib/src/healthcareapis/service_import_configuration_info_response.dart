// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import operation configuration information
class const ServiceImportConfigurationInfoResponse({
  /// If the import operation is enabled.
  final pulumi.Input<bool?>? enabled,

  /// If the FHIR service is in InitialImportMode.
  final pulumi.Input<bool?>? initialImportMode,

  /// The name of the default integration storage account.
  final pulumi.Input<String?>? integrationDataStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'initialImportMode': ?initialImportMode,
      'integrationDataStore': ?integrationDataStore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      initialImportMode: pulumi.decodeOptionalInput(
        map['initialImportMode'],
        pulumi.decodeBool,
      ),
      integrationDataStore: pulumi.decodeOptionalInput(
        map['integrationDataStore'],
        pulumi.decodeString,
      ),
    );
  }
}
