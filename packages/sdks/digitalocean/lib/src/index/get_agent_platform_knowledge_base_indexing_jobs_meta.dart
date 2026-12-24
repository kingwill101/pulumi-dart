// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformKnowledgeBaseIndexingJobsMeta({
  /// Current page number
  required final pulumi.Input<int> page,

  /// Total number of pages
  required final pulumi.Input<int> pages,

  /// Total number of items
  required final pulumi.Input<int> total,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'page': page, 'pages': pages, 'total': total};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      page: pulumi.decodeInput(map['page'], pulumi.decodeInt),
      pages: pulumi.decodeInput(map['pages'], pulumi.decodeInt),
      total: pulumi.decodeInput(map['total'], pulumi.decodeInt),
    );
  }
}
