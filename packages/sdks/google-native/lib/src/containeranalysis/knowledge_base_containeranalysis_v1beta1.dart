// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KnowledgeBaseContaineranalysisV1beta1({
  /// The KB name (generally of the form KB[0-9]+ i.e. KB123456).
  final pulumi.Input<String?>? name,

  /// A link to the KB in the Windows update catalog - https://www.catalog.update.microsoft.com/
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
