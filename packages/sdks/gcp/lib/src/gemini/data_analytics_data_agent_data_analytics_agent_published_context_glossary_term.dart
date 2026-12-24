// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextGlossaryTerm({
  /// Required. The description or meaning of the term.
  required final pulumi.Input<String> description,

  /// Required. User friendly display name of the glossary term.
  required final pulumi.Input<String> displayName,

  /// Optional. A list of general purpose labels associated with this term.
  final pulumi.Input<List<String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
