// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_rule_response.dart';
import 'signing_key_response.dart';

/// This contains the fields corresponding to the definition of a software supply chain step in an in-toto layout. This information goes into a Grafeas note.
class const InTotoResponse({
  /// This field contains the expected command used to perform the step.
  required final pulumi.Input<List<String>> expectedCommand,

  /// The following fields contain in-toto artifact rules identifying the artifacts that enter this supply chain step, and exit the supply chain step, i.e. materials and products of the step.
  required final pulumi.Input<List<ArtifactRuleResponse>> expectedMaterials,
  required final pulumi.Input<List<ArtifactRuleResponse>> expectedProducts,

  /// This field contains the public keys that can be used to verify the signatures on the step metadata.
  required final pulumi.Input<List<SigningKeyResponse>> signingKeys,

  /// This field identifies the name of the step in the supply chain.
  required final pulumi.Input<String> stepName,

  /// This field contains a value that indicates the minimum number of keys that need to be used to sign the step's in-toto link.
  required final pulumi.Input<String> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expectedCommand': expectedCommand,
      'expectedMaterials':
          pulumi.Input.mapInputValue<
            List<ArtifactRuleResponse>,
            List<Map<String, dynamic>>
          >(
            expectedMaterials,
            (value) =>
                pulumi.Input.encodeList<
                  ArtifactRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expectedProducts':
          pulumi.Input.mapInputValue<
            List<ArtifactRuleResponse>,
            List<Map<String, dynamic>>
          >(
            expectedProducts,
            (value) =>
                pulumi.Input.encodeList<
                  ArtifactRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'signingKeys':
          pulumi.Input.mapInputValue<
            List<SigningKeyResponse>,
            List<Map<String, dynamic>>
          >(
            signingKeys,
            (value) =>
                pulumi.Input.encodeList<
                  SigningKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stepName': stepName,
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expectedCommand: pulumi.decodeInput(
        map['expectedCommand'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expectedMaterials: pulumi.decodeInput(
        map['expectedMaterials'],
        (value) => pulumi.decodeObjectList(value, ArtifactRuleResponse.fromMap),
      ),
      expectedProducts: pulumi.decodeInput(
        map['expectedProducts'],
        (value) => pulumi.decodeObjectList(value, ArtifactRuleResponse.fromMap),
      ),
      signingKeys: pulumi.decodeInput(
        map['signingKeys'],
        (value) => pulumi.decodeObjectList(value, SigningKeyResponse.fromMap),
      ),
      stepName: pulumi.decodeInput(map['stepName'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeString),
    );
  }
}
