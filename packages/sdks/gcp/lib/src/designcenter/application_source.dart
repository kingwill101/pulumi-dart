// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationSource({
  /// Application template revision URI.
  final pulumi.Input<String?>? applicationTemplateRevision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTemplateRevision': ?applicationTemplateRevision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTemplateRevision: pulumi.decodeOptionalInput(
        map['applicationTemplateRevision'],
        pulumi.decodeString,
      ),
    );
  }
}
