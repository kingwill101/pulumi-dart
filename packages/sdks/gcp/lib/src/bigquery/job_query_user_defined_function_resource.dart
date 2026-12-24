// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobQueryUserDefinedFunctionResource({
  /// An inline resource that contains code for a user-defined function (UDF).
  /// Providing a inline code resource is equivalent to providing a URI for a file containing the same code.
  final pulumi.Input<String?>? inlineCode,

  /// A code resource to load from a Google Cloud Storage URI (gs://bucket/path).
  final pulumi.Input<String?>? resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlineCode': ?inlineCode,
      'resourceUri': ?resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlineCode: pulumi.decodeOptionalInput(
        map['inlineCode'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeOptionalInput(
        map['resourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
