// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates that the builder claims certain fields in this message to be complete.
class const GrafeasV1SlsaProvenanceZeroTwoSlsaCompletenessResponse({
  required final pulumi.Input<bool> environment,
  required final pulumi.Input<bool> materials,
  required final pulumi.Input<bool> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'materials': materials,
      'parameters': parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeBool),
      materials: pulumi.decodeInput(map['materials'], pulumi.decodeBool),
      parameters: pulumi.decodeInput(map['parameters'], pulumi.decodeBool),
    );
  }
}
