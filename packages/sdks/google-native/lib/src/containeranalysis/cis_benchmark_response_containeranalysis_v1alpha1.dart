// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A compliance check that is a CIS benchmark.
class const CisBenchmarkResponseContaineranalysisV1alpha1({
  /// The profile level of this CIS benchmark check.
  required final pulumi.Input<int> profileLevel,

  /// The severity level of this CIS benchmark check.
  required final pulumi.Input<String> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileLevel': profileLevel,
      'severity': severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileLevel: pulumi.decodeInput(map['profileLevel'], pulumi.decodeInt),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
    );
  }
}
