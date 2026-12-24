// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_level_deploymentmanager_v2beta.dart';

class const DiagnosticDeploymentmanagerV2beta({
  /// JsonPath expression on the resource that if non empty, indicates that this field needs to be extracted as a diagnostic.
  final pulumi.Input<String?>? field,

  /// Level to record this diagnostic.
  final pulumi.Input<DiagnosticLevelDeploymentmanagerV2beta?>? level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': ?field,
      'level':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticLevelDeploymentmanagerV2beta,
            String
          >(level, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      level: pulumi.decodeEnumOptionalInput(
        map['level'],
        DiagnosticLevelDeploymentmanagerV2beta.fromValue,
      ),
    );
  }
}
