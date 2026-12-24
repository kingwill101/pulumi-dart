// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainOsVarStore({
  final pulumi.Input<String?>? path,
  final pulumi.Input<String?>? template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'template': ?template};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      template: pulumi.decodeOptionalInput(
        map['template'],
        pulumi.decodeString,
      ),
    );
  }
}
