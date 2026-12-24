// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A resource selected from ARM
class const SelectedResourceResponse({
  /// Id of the connection
  required final pulumi.Input<String> id,

  /// Location of the connection
  final pulumi.Input<String?>? location,

  /// Name of the connection
  final pulumi.Input<String?>? name,

  /// Name of the subscription with the connection
  final pulumi.Input<String?>? subscriptionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'location': ?location,
      'name': ?name,
      'subscriptionName': ?subscriptionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subscriptionName: pulumi.decodeOptionalInput(
        map['subscriptionName'],
        pulumi.decodeString,
      ),
    );
  }
}
