// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer-initiated diagnostic log collection storage properties
class const DiagnosticStoragePropertiesResponse({
  /// Authentication Type
  required final pulumi.Input<String> authenticationType,

  /// ConnectionString of the diagnostic storage account
  final pulumi.Input<String?>? connectionString,

  /// ResourceId of the diagnostic storage account
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'connectionString': ?connectionString,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
