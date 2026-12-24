// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Grafana users settings
class const UsersResponse({
  /// Set to true so viewers can access and use explore and perform temporary edits on panels in dashboards they have access to. They cannot save their changes.
  final pulumi.Input<bool?>? viewersCanEdit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'viewersCanEdit': ?viewersCanEdit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      viewersCanEdit: pulumi.decodeOptionalInput(
        map['viewersCanEdit'],
        pulumi.decodeBool,
      ),
    );
  }
}
