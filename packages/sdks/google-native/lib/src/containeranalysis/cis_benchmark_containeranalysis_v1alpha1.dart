// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cis_benchmark_severity_containeranalysis_v1alpha1.dart';

/// A compliance check that is a CIS benchmark.
class const CisBenchmarkContaineranalysisV1alpha1({
  /// The profile level of this CIS benchmark check.
  final pulumi.Input<int?>? profileLevel,

  /// The severity level of this CIS benchmark check.
  final pulumi.Input<CisBenchmarkSeverityContaineranalysisV1alpha1?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileLevel': ?profileLevel,
      'severity':
          ?pulumi.Input.mapOptionalInputValue<
            CisBenchmarkSeverityContaineranalysisV1alpha1,
            String
          >(severity, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileLevel: pulumi.decodeOptionalInput(
        map['profileLevel'],
        pulumi.decodeInt,
      ),
      severity: pulumi.decodeEnumOptionalInput(
        map['severity'],
        CisBenchmarkSeverityContaineranalysisV1alpha1.fromValue,
      ),
    );
  }
}
