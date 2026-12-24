// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorUser({
  /// Email of the user used by Datadog for contacting them if needed. Changing this forces a new Datadog Monitor to be created.
  required final pulumi.Input<String> email,

  /// The name which should be used for this user_info. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Phone number of the user used by Datadog for contacting them if needed. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'name': name,
      'phoneNumber': ?phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
