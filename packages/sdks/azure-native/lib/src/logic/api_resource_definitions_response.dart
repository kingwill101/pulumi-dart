// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Api resource definition.
class const ApiResourceDefinitionsResponse({
  /// The modified swagger url.
  final pulumi.Input<String?>? modifiedSwaggerUrl,

  /// The original swagger url.
  final pulumi.Input<String?>? originalSwaggerUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modifiedSwaggerUrl': ?modifiedSwaggerUrl,
      'originalSwaggerUrl': ?originalSwaggerUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modifiedSwaggerUrl: pulumi.decodeOptionalInput(
        map['modifiedSwaggerUrl'],
        pulumi.decodeString,
      ),
      originalSwaggerUrl: pulumi.decodeOptionalInput(
        map['originalSwaggerUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
