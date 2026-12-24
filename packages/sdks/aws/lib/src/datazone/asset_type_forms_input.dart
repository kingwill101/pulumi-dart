// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetTypeFormsInput({
  required final pulumi.Input<String> mapBlockKey,
  final pulumi.Input<bool?>? required,
  required final pulumi.Input<String> typeIdentifier,
  required final pulumi.Input<String> typeRevision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mapBlockKey': mapBlockKey,
      'required': ?required,
      'typeIdentifier': typeIdentifier,
      'typeRevision': typeRevision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      typeIdentifier: pulumi.decodeInput(
        map['typeIdentifier'],
        pulumi.decodeString,
      ),
      typeRevision: pulumi.decodeInput(
        map['typeRevision'],
        pulumi.decodeString,
      ),
    );
  }
}
