// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyzer_configuration_internal_access.dart';
import 'analyzer_configuration_unused_access.dart';

class const AnalyzerConfiguration({
  /// Specifies the configuration of an internal access analyzer for an AWS organization or account. This configuration determines how the analyzer evaluates access within your AWS environment. See `internalAccess` Block for details.
  final pulumi.Input<AnalyzerConfigurationInternalAccess?>? internalAccess,

  /// Specifies the configuration of an unused access analyzer for an AWS organization or account. See `unusedAccess` Block for details.
  final pulumi.Input<AnalyzerConfigurationUnusedAccess?>? unusedAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalAccess':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyzerConfigurationInternalAccess,
            Map<String, dynamic>
          >(internalAccess, (value) => value.toMap()),
      'unusedAccess':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyzerConfigurationUnusedAccess,
            Map<String, dynamic>
          >(unusedAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internalAccess: pulumi.decodeOptionalObjectInput(
        map['internalAccess'],
        AnalyzerConfigurationInternalAccess.fromMap,
      ),
      unusedAccess: pulumi.decodeOptionalObjectInput(
        map['unusedAccess'],
        AnalyzerConfigurationUnusedAccess.fromMap,
      ),
    );
  }
}
