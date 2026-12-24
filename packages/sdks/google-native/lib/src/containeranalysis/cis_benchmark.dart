// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cis_benchmark_severity.dart';

/// A compliance check that is a CIS benchmark.
class const CisBenchmark({
  final pulumi.Input<int?>? profileLevel,
  final pulumi.Input<CisBenchmarkSeverity?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileLevel': ?profileLevel,
      'severity':
          ?pulumi.Input.mapOptionalInputValue<CisBenchmarkSeverity, String>(
            severity,
            (value) => value.wireValue,
          ),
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
        CisBenchmarkSeverity.fromValue,
      ),
    );
  }
}
