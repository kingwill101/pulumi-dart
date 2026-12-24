// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagCorpusVectorDbConfigRagManagedDbAnn({
  /// Number of leaf nodes in the tree-based structure. Default value is 500.
  final pulumi.Input<int?>? leafCount,

  /// The depth of the tree-based structure. Only depth values of 2 and 3 are supported. Default value is 2.
  final pulumi.Input<int?>? treeDepth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'leafCount': ?leafCount, 'treeDepth': ?treeDepth};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leafCount: pulumi.decodeOptionalInput(map['leafCount'], pulumi.decodeInt),
      treeDepth: pulumi.decodeOptionalInput(map['treeDepth'], pulumi.decodeInt),
    );
  }
}
