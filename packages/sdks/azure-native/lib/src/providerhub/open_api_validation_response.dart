// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenApiValidationResponse({
  /// Indicates whether a non compliance response is allowed for a LIST call
  final pulumi.Input<bool?>? allowNoncompliantCollectionResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNoncompliantCollectionResponse':
          ?allowNoncompliantCollectionResponse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNoncompliantCollectionResponse: pulumi.decodeOptionalInput(
        map['allowNoncompliantCollectionResponse'],
        pulumi.decodeBool,
      ),
    );
  }
}
