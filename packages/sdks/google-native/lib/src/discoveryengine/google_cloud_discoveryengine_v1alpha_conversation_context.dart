// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines context of the conversation
class const GoogleCloudDiscoveryengineV1alphaConversationContext({
  /// The current active document the user opened. It contains the document resource reference.
  final pulumi.Input<String?>? activeDocument,

  /// The current list of documents the user is seeing. It contains the document resource references.
  final pulumi.Input<List<String>?>? contextDocuments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDocument': ?activeDocument,
      'contextDocuments': ?contextDocuments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDocument: pulumi.decodeOptionalInput(
        map['activeDocument'],
        pulumi.decodeString,
      ),
      contextDocuments: pulumi.decodeOptionalInput(
        map['contextDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
