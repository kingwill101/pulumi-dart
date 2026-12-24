// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// the constraints of the bot meta data.
class const ServiceProviderParameterMetadataConstraintsResponse({
  /// Whether required the constraints of the bot meta data.
  final pulumi.Input<bool?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'required': ?required};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
    );
  }
}
