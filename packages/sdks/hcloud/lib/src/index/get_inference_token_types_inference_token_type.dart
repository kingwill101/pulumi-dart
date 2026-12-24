// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInferenceTokenTypesInferenceTokenType({
  /// Whether Inference Tokens of this type can currently be created.
  required final pulumi.Input<bool> available,

  /// Date of the Inference Token Type deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// Description of the Inference Token Type.
  required final pulumi.Input<String> description,

  /// ID of the Inference Token Type.
  required final pulumi.Input<int> id,

  /// Whether the Inference Token Type is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// How an Inference Token of this type is billed.
  required final pulumi.Input<String> kind,

  /// Name of the Inference Token Type.
  required final pulumi.Input<String> name,

  /// Date of the Inference Token Type removal. After this date, the Inference Token Type cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'id': id,
      'isDeprecated': isDeprecated,
      'kind': kind,
      'name': name,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeBool),
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
