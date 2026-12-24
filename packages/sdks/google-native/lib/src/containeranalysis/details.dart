// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_containeranalysis_v1beta1.dart';

/// Details of an attestation occurrence.
class const Details({
  /// Attestation for the resource.
  required final pulumi.Input<AttestationContaineranalysisV1beta1> attestation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation':
          pulumi.Input.mapInputValue<
            AttestationContaineranalysisV1beta1,
            Map<String, dynamic>
          >(attestation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeObjectInput(
        map['attestation'],
        AttestationContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
