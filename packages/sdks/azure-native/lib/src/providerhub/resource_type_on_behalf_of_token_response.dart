// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceTypeOnBehalfOfTokenResponse({
  /// The action name.
  final pulumi.Input<String?>? actionName,

  /// This is a TimeSpan property.
  final pulumi.Input<String?>? lifeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actionName': ?actionName, 'lifeTime': ?lifeTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeOptionalInput(
        map['actionName'],
        pulumi.decodeString,
      ),
      lifeTime: pulumi.decodeOptionalInput(
        map['lifeTime'],
        pulumi.decodeString,
      ),
    );
  }
}
