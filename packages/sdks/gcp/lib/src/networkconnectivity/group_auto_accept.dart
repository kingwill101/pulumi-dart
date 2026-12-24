// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupAutoAccept({
  /// A list of project ids or project numbers for which you want to enable auto-accept. The auto-accept setting is applied to spokes being created or updated in these projects.
  required final pulumi.Input<List<String>> autoAcceptProjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoAcceptProjects': autoAcceptProjects};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAcceptProjects: pulumi.decodeInput(
        map['autoAcceptProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
