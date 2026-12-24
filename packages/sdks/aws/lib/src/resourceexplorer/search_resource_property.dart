// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SearchResourceProperty({
  /// Details about this property. The content of this field is a JSON object that varies based on the resource type.
  required final pulumi.Input<String> data,

  /// The date and time that the information about this resource property was last updated.
  required final pulumi.Input<String> lastReportedAt,

  /// Name of this property of the resource.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data,
      'lastReportedAt': lastReportedAt,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      lastReportedAt: pulumi.decodeInput(
        map['lastReportedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
